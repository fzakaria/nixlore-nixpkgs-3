From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dnscrypt-wrapper: use dnscrypt-proxy1
Date: Mon, 11 May 2020 15:44:40 +0000
Message-ID: <85900.c626784886@nixpkgs.nixlore.dev>
In-Reply-To: <85900@nixpkgs.nixlore.dev>
References: <85900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85900#issuecomment-626784886
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @rnhmjoj Has there been any discussion with upstream about why DNSCrypt/dnscrypt-proxy@519af2e#diff-882438215b589ae5bb3f1b4ab0f2f512 has happened?

No, I don't think so.

> Maybe you could explain your usecase, and there's another way, instead of using an unmaintained older package version.

Yes, I could open an issue but the author expressed the `-verify` feature would better be in an external tool so it doesn't look like there's going to be one in dnscrypt-proxy 2. It's probably better to open an issue in dnscrypt-wrapper, which is directly affected.

In any case I'm pretty sure the only option is to write a tool to verify the keys. I'm probably going to write it myself but it will take time. 

> dnscrypt-wrapper is itself a fork of the dnscrypt-proxy 1.x code that has barely been touched in years; 

Yeah, the world seems to have chosen (once again) the technically messier solution (DNS over HTTP/TLS). I may be the only one still using this but given the program has not been officially deprecated and is still working I don't see why it should be removed.

I'll move the definition of dnscrypt-proxy1 out of `all-packages.nix` to make it only available to dnscrypt-wrapper.
