From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thonny: 3.0.0b3 -> 3.0.1
Date: Sat, 20 Oct 2018 18:14:53 +0000
Message-ID: <48755.rc226835284@nixpkgs.nixlore.dev>
In-Reply-To: <48755.patch.2fd8732ccc1f@nixpkgs.nixlore.dev>
References: <48755@nixpkgs.nixlore.dev> <48755.patch.2fd8732ccc1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48755#discussion_r226835284
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/thonny/default.nix b/pkgs/applications/editors/thonny/default.nix
> @@ -4,16 +4,23 @@ with python3.pkgs;
> [...]
> +  propagatedBuildInputs = with python3.pkgs; [ jedi
> +                                               pyserial
> +					       tkinter
> +					       docutils
> +					       pylint
> +					       mypy
> +					       pyperclip
> +					     ];

Please fix the indentation here. nipxkgs policy is indentation by two spaces. Also the `jedi` should be in its own line, `pyserial` indented like everything else and the closing bracket at the same indentation level as the line with the opening bracket. Like this:

```
propagatedBuildInputs = with python3.pkgs; [
  jedi
  pyserial
  tkinter
  docutils
  pylint
  mypy
  pyperclip
];
```
