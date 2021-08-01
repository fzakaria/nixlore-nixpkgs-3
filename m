From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.enableIPv6 is broken
Date: Sun, 01 Aug 2021 06:31:37 +0000
Message-ID: <87802.c890461691@nixpkgs.nixlore.dev>
In-Reply-To: <87802@nixpkgs.nixlore.dev>
References: <87802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87802#issuecomment-890461691
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If not changing the behavior of `networking.enableIPv6` I think it should be renamed to reflect what it really does. The `kernelParams` solution looks more robust but it's not clear if there are any implications of it. Personally I use a combination of `boot.kernelParams = [ "ipv6.disable=1" ]` and `networking.enableIPv6 = false`.
