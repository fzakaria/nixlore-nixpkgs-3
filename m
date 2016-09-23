From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] A couple of vulkan utilities
Date: Fri, 23 Sep 2016 17:38:58 +0000
Message-ID: <14404.c249255858@nixpkgs.nixlore.dev>
In-Reply-To: <14404@nixpkgs.nixlore.dev>
References: <14404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14404#issuecomment-249255858
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corngood 

> I don't understand how that getRev is supposed to work. Should we remove it?

I'm not sure why it's failing, but it's important that we keep it or something very similar to ensure that revisions don't fall out of sync with what the package expects. What's unclear about its mode of operation? It reads the first 40 bytes from a file in the source which identifies a git hash.

> Are the dependencies even needed for anything other than the demos?

Yes, for example shaderc requires glslang.
