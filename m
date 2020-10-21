From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender segfaults on start
Date: Wed, 21 Oct 2020 09:01:04 +0000
Message-ID: <75868.c713421699@nixpkgs.nixlore.dev>
In-Reply-To: <75868@nixpkgs.nixlore.dev>
References: <75868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75868#issuecomment-713421699
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to spend a day bisecting this issue, using arx-libertatis as a reference. It looks like the problem started with the update glibc 2.27 -> 2.30, between 19.09 and 20.03. Specifically 447edaa32fcee706be24db4389f4759fad68a785. 

I'm not 100% sure because bisecting a staging merge is tricky, but this is what came up. I don't have an explanation for how a change in glibc could cause this problem, though.
