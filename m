From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svaba: init at 1.1.0
Date: Thu, 31 Oct 2019 04:33:04 +0000
Message-ID: <72326.rc340956734@nixpkgs.nixlore.dev>
In-Reply-To: <72326.patch.9d7010092e54@nixpkgs.nixlore.dev>
References: <72326@nixpkgs.nixlore.dev> <72326.patch.9d7010092e54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72326#discussion_r340956734
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/svaba/default.nix b/pkgs/applications/science/biology/svaba/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    owner = "walaj";
> +    repo = "${pname}";
> +    rev = "${version}";
> +    sha256 = "1vv5mc9z5d22kgdy7mm27ya5aahnqgkcrskdr2405058ikk9g8kp";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ zlib bzip2 lzma ];

for autotool builds, use autoreconfHook, this will set the correct install paths for the build.
```suggestion
  nativeBuildInputs = [ autoreconfHook ];

  buildInputs = [ zlib bzip2 lzma ];
```
