From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.splitString throws "stack overflow (possible infinite recursion)" on big strings
Date: Tue, 17 Sep 2019 18:29:24 +0000
Message-ID: <68951.c532344678@nixpkgs.nixlore.dev>
In-Reply-To: <68951@nixpkgs.nixlore.dev>
References: <68951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68951#issuecomment-532344678
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hum just in case anyone has some insight, I've arranged my code in different ways (listToAttrs + namedValuePair) but everytime it fails with
`error: stack overflow (possible infinite recursion)`

The code in question
 ```
 /*
    Converts the kernel final configuration file into a structured nix config
    Example:
      loadConfig linux.configfile
    returns
        { IDE = "y"; ... }
   */
  loadConfig = configFilename: let

    # readLines = builtins.trace "splitting strings" splitString "\n" (builtins.readFile configFilename);
    lines = filter (x: builtins.typeOf x == "string")
        (builtins.split "\n" (builtins.readFile configFilename));

    # lines = [
    #   ''CONFIG_NLS_DEFAULT="utf8"''
    #   ''CONFIG_THREAD_INFO_IN_TASK=y''
    #   ''# CONFIG_LOCALVERSION_AUTO is not set''
    # ];
    parseLine = line:
      let
        # String options have double quotes, e.g. 'CONFIG_NLS_DEFAULT="utf8"' and allow escaping.
        match_freeform = builtins.match ''^CONFIG_([A-Za-z0-9_]+)="(.*)"$'' line;
        match_tristate = builtins.match ''^CONFIG_([A-Za-z0-9_]+)=(.*)$'' line;
        match_unset = builtins.match ''^# CONFIG_([A-Za-z0-9_]+) is not set$'' line;
        match = if (match_freeform != null && (length match_freeform == 2) ) then
          # nameValuePair (head match_freeform) (last match_freeform)
          { "${head match_freeform}" = last match_freeform; }
        else if (match_tristate != null && (length match_tristate == 2)) then
          # nameValuePair (head match_tristate) (last match_tristate)
          { "${head match_tristate}" = last match_tristate; }
        else if (match_unset != null) then
          # nameValuePair (head match_unset) "n"
          { "${head match_unset}" = "n"; }
        else
          # null
          {}
        ;

      in
        match;
    in
      foldr (line: prev: (lib.traceVal (parseLine line)) // prev) {} lines ;

```
and I test it in a repl via:
`lib.kernel.loadConfig linux.configfile`
