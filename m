From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 13:40:28 +0000
Message-ID: <74562.rc357979676@nixpkgs.nixlore.dev>
In-Reply-To: <74562.r332264724@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.r332264724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357979676
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pick-colour-picker/default.nix b/pkgs/development/python-modules/pick-colour-picker/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "stuartlangridge";
> +    repo = "ColourPicker";
> +    rev = "3ec9406d787ce373f6db0d520ed38a921edb9473";
> +    sha256 = "04l8ch9297nhkgcmyhsbg0il424c8vy0isns1c7aypn0zp0dc4zd";
> +  };
> +
> +  propagatedBuildInputs = [

Regular dependencies should go to `buildInputs` and Python libraries to `propagatedBuildInputs` or better `pythonPath` (it appears it is no longer deprecated).
