From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Chromium build optimizations
Date: Sat, 10 Nov 2018 14:50:59 +0000
Message-ID: <49797.rc232454161@nixpkgs.nixlore.dev>
In-Reply-To: <49797.patch.d0351ad3b65b@nixpkgs.nixlore.dev>
References: <49797@nixpkgs.nixlore.dev> <49797.patch.d0351ad3b65b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49797#discussion_r232454161
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/patches/no-build-timestamps.patch b/pkgs/applications/networking/browsers/chromium/patches/no-build-timestamps.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ chromium-70.0.3538.67/build/compute_build_timestamp.py	2018-11-03 18:35:20.542943107 +0200
> +@@ -94,6 +94,12 @@
> +       'build_type', help='The type of build', choices=('official', 'default'))
> +   args = argument_parser.parse_args()
> + 
> ++  # I don't trust LASTCHANGE magic, and I definelly want something deterministic here
> ++  SOURCE_DATE_EPOCH = os.getenv("SOURCE_DATE_EPOCH", None)
> ++  if SOURCE_DATE_EPOCH is not None:

@volth added assert for missing SOURCE_DATE_EPOCH as suggested
