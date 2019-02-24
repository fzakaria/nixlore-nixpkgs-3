From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Okular: Unable to open (Drawing|Annotating)Tools XML
Date: Sun, 24 Feb 2019 20:32:25 +0000
Message-ID: <34837.c466814045@nixpkgs.nixlore.dev>
In-Reply-To: <34837@nixpkgs.nixlore.dev>
References: <34837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34837#issuecomment-466814045
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone else trying to install Okular, here is what I did to fix the various issues :
 
Copying `tools.xml` to `.local/share/okular` fixed the missing "Annotation Tools XML Definition".
You must also copy `drawingtools.xml` to fix the "Drawing Tools XML Definition".

Then copy all of the png files under `okular/ui/data/` into `.local/share/okular/pics`.

If you're having trouble with missing icons I got mine to show up by installing `breeze-icons breeze-qt5` packages, and setting `programs.qt5ct.enable = true;` in my config.

I'm not precisely sure what the "minimal" requirements really were from these things I did; but I thought they might be useful to someone later. :+1: 

Was this a mistake? Or is there a rationale behind leaving out the icons?
I've run into this same issue with Gnome applications all the time. It seems like a pattern.
