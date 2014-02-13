From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Thu, 13 Feb 2014 23:29:42 +0000
Message-ID: <1455.c35039470@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35039470
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some tests, and it seems not walking the subdirectories as expected:
"At runtime, GSettings looks for schemas in the glib-2.0/schemas subdirectories of all directories specified in the XDG_DATA_DIRS environment variable."
Only means it looks for glib-2.0/schemas directories in the XDG directories, not in the subdirectories of glib-2.0/schemas.

I propose the following (working):

```
mkdir -p $out/share/${name}
mv $out/share/glib-2.0 $out/share/${name}
```

Then when wrapping the program, add XDG_DATA_DIRS : $out/share/${name}
