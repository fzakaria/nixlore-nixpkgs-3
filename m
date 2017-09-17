From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sun, 17 Sep 2017 03:10:25 +0000
Message-ID: <27394.c330011388@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-330011388
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok,You won't like _how_ I did this, but:

```
    examples =[
      (testEx {
        title = "constructing a concat function with foldr";
        test = rec {
          concat = fold (a: b: a + b) "z";
          ensure = concat [ "a" "b" "c" ] == "abcz";
        };
      })
```

produced:

![screenshot-2017-9-17 nixpkgs contributors guide](https://user-images.githubusercontent.com/76716/30517650-26ff8690-9b34-11e7-931d-79ee43741436.png)

and if the `ensure` is wrong, it'll fail to build the manual. ... just an experiment...:

```nix
{
  testEx = test:
    assert test.test.ensure;
    let
      posTest = builtins.unsafeGetAttrPos "test" test;
      posVerify = builtins.unsafeGetAttrPos "ensure" test.test;

      fullContent = lib.strings.splitString "\n" (builtins.readFile posTest.file);
      endsAtVerify = lib.lists.take posVerify.line fullContent;
      onlyTestLines = lib.lists.drop posTest.line endsAtVerify;

      onlyTest = lib.strings.concatStringsSep "\n" onlyTestLines;
      asExample = builtins.replaceStrings ["ensure = " " == "] ["" "\n=> "] onlyTest;

      removeWhitespace = text:
        let
          lines = lib.strings.splitString "\n" text;
          firstLine = builtins.head lines;
          normalized = lib.strings.stringAsChars
            (c: if c == " " then " " else ".")
            firstLine;
          normaSplit = lib.strings.splitString "." normalized;
        in
           lib.strings.concatMapStrings
             (line:
               let
                 p = lib.strings.removePrefix (builtins.head normaSplit) line;
               in "${p}\n")
             lines;

    in ({ title, test }: {
      inherit title;
      body = removeWhitespace asExample;
    }) test;
}
```

I've removed this bit of code from my branch.
