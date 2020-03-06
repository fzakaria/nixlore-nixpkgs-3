From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-cryptonite does not work on older CPUs
Date: Fri, 06 Mar 2020 19:47:37 +0000
Message-ID: <81915.c595932919@nixpkgs.nixlore.dev>
In-Reply-To: <81915@nixpkgs.nixlore.dev>
References: <81915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81915#issuecomment-595932919
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I **personally** like stuff to be as optimal as it can be by default. In this case, despite obvious complications, I think we should stick to building faster binary that works on most machines. That way all users unaware of this issue will get the fast version which will most likely work for them. For users with older CPUs, they will need to opt-out from optimization and probably rebuild a lot of packages but at least it would be explicit action one takes so such users will be aware of the trade-off.

If we decide to go with disabling `AES-NI` I will personally define overlay. Not because I necessary believe this would have a great impact on performance but because I don't want to have this as a variable when ever I'm debugging performance related issues.

As for the hydra specifically, I think this is unfortunate but there likely be similar issues with packages outside of Haskell set as well. Maybe we can bring more maintainers together and find some general approach that works for all such issues?
