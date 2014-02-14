From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Fri, 14 Feb 2014 00:55:57 +0000
Message-ID: <1455.c35045311@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35045311
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What's the reason to patch glib? It gives you already a way to look into other directories.
To avoid moving directories, a safer approach would be:

```
mkdir -p $out/share/${name}/glib-2.0/schemas
mv $out/share/glib-2.0/schemas/gschemas.compiled $out/share/${name}/glib-2.0/schemas/
```
