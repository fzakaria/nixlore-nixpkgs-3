From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE5 starting slow on unstable
Date: Mon, 06 Jun 2016 11:23:54 +0000
Message-ID: <15632.c223932471@nixpkgs.nixlore.dev>
In-Reply-To: <15632@nixpkgs.nixlore.dev>
References: <15632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15632#issuecomment-223932471
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What font rendering are you referring to? Is it related to #13519?

No, the issue here is simple failure to respect selected font sizes. The more pressing issue was the graphics performance. My desktop was nearly unusable because the compositor was too slow. Anything that required a repaint (opening a menu or a window, switching between virtual desktops...) incurred latency > 1s. I think the root of this problem is that KDE upstream doesn't test new Frameworks releases with stable Plasma releases; i.e. because Frameworks 5.22 was released after Plasma 5.6.0, it has only been tested with Plasma 5.7 (unreleased).
