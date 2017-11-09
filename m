From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebook2cw: init at 0.8.2
Date: Thu, 09 Nov 2017 13:12:44 +0000
Message-ID: <31416.rc149956664@nixpkgs.nixlore.dev>
In-Reply-To: <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
References: <31416@nixpkgs.nixlore.dev> <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31416#discussion_r149956664
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ebook2cw/default.nix b/pkgs/applications/misc/ebook2cw/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +#  src = fetchsvn {
> +#    url = "http://svn.fkurz.net/ebook2cw/tags/${name}/";
> +#    sha256 = "0n2p1i8cnnl2y3cdw8knx1vvs39sid45fr59p6f4vrprmb37l9yq";
> +#  };
> +
> +  buildInputs = [ lame libvorbis ];
> +
> +  patchPhase = "patch -p0 < ${./configfile.patch}";

Append `a/` and `b/` to the first two lines of the patch:

```
--- a/ebook2cw.c	2017-11-08 19:52:58.298131348 -0700
+++ b/ebook2cw.c	2017-11-08 19:53:02.588231067 -0700
@@ -136,7 +136,7 @@
 	char isomap[256][4]; 		/* by these strings */
 	char utf8map[256][8];

-	char configfile[1025];
+	char configfile[2048];

 	char id3_author[80],
 		id3_title[80],
```

Then you can just use `patches` list, that would make it easier for other people to apply their own patches:

```
patches = [ ./configfile.patch ];
```
