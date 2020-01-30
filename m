From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.buildLayeredImage: store all paths passed in final layer
Date: Thu, 30 Jan 2020 19:47:14 +0000
Message-ID: <78786.c580423085@nixpkgs.nixlore.dev>
In-Reply-To: <78786@nixpkgs.nixlore.dev>
References: <78786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78786#issuecomment-580423085
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purefn Sorry, I should have provided more explanations ;) 

In the image you are building, the second layer contains both `bash` and `hello` store paths, and `hello` is the first store path in the list. So, it is added to the layer and the image command would works (while `bash` is not in the layer since it is the second element of the store path).

To easily write a test, I think we should write a test loading an image containing only 2 layers: the "bulk" and customization layers. In the bulk layer, we could add several store paths and ensure all of them are in the image. This test is more complicated to write with several layers because it hard to know the destination layer of store paths.
However, when I tried to build a 2 layers images, i got an issue which I'm fixing in #78834...
