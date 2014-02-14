From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to handle cache files in environments such as gschemas.compiled
Date: Fri, 14 Feb 2014 01:06:18 +0000
Message-ID: <1455.c35045881@nixpkgs.nixlore.dev>
In-Reply-To: <1455@nixpkgs.nixlore.dev>
References: <1455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1455#issuecomment-35045881
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok this is an even better solution, as it also moves the .xml, however it relies on m4'ism:

```
installFlags = "gsettingsschemadir=\${out}/share/${name}/glib-2.0/schemas/";
```

Together with the XDG dir $out/share/${name}.
