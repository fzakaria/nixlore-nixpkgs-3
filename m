From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Tue, 05 Jan 2016 15:45:08 +0000
Message-ID: <11740.c169039253@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169039253
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's super confusing to me. Shouldn't `glxinfo`, and anything else, use the unfree `libglx.so` when that is the one that is installed? Does NixOS have different packages bypassing the driver that's installed and using whatever driver they choose?

@heydojo I'm not sure what `switchlibglx` is supposed to do, especially in the context of NixOS. At first glance it seems like we should delete that script since the driver should be declared in the NixOS config. How does this relate to `glxinfo` though? Asking that not to be sarcastic, but because I don't know.
