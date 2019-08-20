From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] castget: init at 1_2_4
Date: Tue, 20 Aug 2019 15:23:49 +0000
Message-ID: <65492.rc315754141@nixpkgs.nixlore.dev>
In-Reply-To: <65492.rc314999627@nixpkgs.nixlore.dev>
References: <65492@nixpkgs.nixlore.dev> <65492.rc314999627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65492#discussion_r315754141
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/castget/default.nix b/pkgs/applications/networking/feedreaders/castget/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mlj";
> +    repo = pname;
> +    rev = "rel_${version}";
> +    sha256 = "1pfrjmsikv35cc0praxgim26zq4r7dfp1pkn6n9fz3fm73gxylyv";
> +  };
> +  prePatch = ''
> +    touch NEWS

Did you mean to run `automake --add-missing` in the `preAutoreconf` hook? That fails with the same errors. It seems from the log that this command is run with these flags by the autoreconf hook itself:

```
autoreconf: running: /nix/store/0yl3mx4f8f1bnmyfzxv6a3bik7c2ni87-autoconf-2.69/bin/autoconf --force
autoreconf: running: /nix/store/0yl3mx4f8f1bnmyfzxv6a3bik7c2ni87-autoconf-2.69/bin/autoheader --force
autoreconf: running: automake --add-missing --copy --force-missing
```

Using the same `touch` commands but only using `preAutoreconf` instead of `prePatch` works as well.

From AFAIK, the requirement for these files is a GNU strictness that probably stayed there from the old days this software was distributed by them. The release is from 2017 so I'm not surprised it's not documented.

See this: https://www.gnu.org/software/automake/manual/automake.html#index-gnu-strictness
