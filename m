From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.emacs.{enable, install} do not work
Date: Mon, 23 Sep 2019 19:23:05 +0000
Message-ID: <69287.c534246344@nixpkgs.nixlore.dev>
In-Reply-To: <69287@nixpkgs.nixlore.dev>
References: <69287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69287#issuecomment-534246344
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems I found the effect.
Look at the full code replaced:
```nix
    environment.variables = {
      # This is required so that GTK applications launched from Emacs
      # get properly themed:
      GTK_DATA_PREFIX = "${config.system.path}";
    } // (if cfg.defaultEditor then {
        EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor";
      } else {});
```

That means that to:
```
{
      # This is required so that GTK applications launched from Emacs
      # get properly themed:
      GTK_DATA_PREFIX = "${config.system.path}";
    }
```
`if` default editor is `emacs` `=>` `EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor"`
Else - add to the set `{}`, aka add `Nothing`.

What got inserted:
```nix
environment.variables.EDITOR = mkIf cfg.defaultEditor (mkOverride 900 "${editorScript}/bin/emacseditor");
```
If `cfg.defaultEditor` - `EDITOR = mkOverride 900 "${editorScript}/bin/emacseditor"`
Else - force `EDITOR = [ ]`, aka force `EDITOR = Empty list`.

So before in `else` case - `EDITOR` war was not touched. And after this commit in `else` `EDITOR` becomes empty.

Since:
https://github.com/NixOS/nixpkgs/blob/c277a508fceb086eb4e71682957d731447d08b74/lib/modules.nix#L408
Pam-pam pam.

So, seems like new code always modifies the EDITOR variable, it is or Emacs or nothing. Which I am keen for that BTW :slightly_smiling_face:. Or do I not know the Nix enough, and there some very strange case that the `EDITOR = [ ]` does not declare an empty value of a variable.
