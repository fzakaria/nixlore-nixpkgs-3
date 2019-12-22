From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Sun, 22 Dec 2019 12:00:47 +0000
Message-ID: <75584.rc360701035@nixpkgs.nixlore.dev>
In-Reply-To: <75584.rc360561406@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.rc360561406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r360701035
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/settings-formats.nix b/lib/settings-formats.nix
> @@ -0,0 +1,51 @@
> [...]
> +      value = nullOr (oneOf [
> +        bool
> +        int
> +        float
> +        str
> +        (attrsOf value)
> +        (listOf value)
> +      ]) // {

Ah, missed that.
