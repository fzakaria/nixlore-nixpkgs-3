From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Thu, 30 Jan 2020 16:40:26 +0000
Message-ID: <78786.c580342506@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-580342506
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo 
> The test is not working as expected.

How is it not working as expected? It builds an image with 3 layers: the first is the layer with `glibc`, the second layer has both `bash` and `hello`, the third layer is the "customization" layer. 

That's exactly what I expected it to produce when I wrote the test. Were your expectations different?
