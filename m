From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pharo VM is old
Date: Thu, 18 Apr 2019 01:43:32 +0000
Message-ID: <24616.c484323569@nixpkgs.nixlore.dev>
In-Reply-To: <24616@nixpkgs.nixlore.dev>
References: <24616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24616#issuecomment-484323569
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like Pharo has replaced the pharo VM (or at least the GitHub repo?) with <https://github.com/opensmalltalk/opensmalltalk-vm>.

According to its [README.md](https://github.com/OpenSmalltalk/opensmalltalk-vm/blob/Cog/README.md) of the latter, the `opensmalltalk/opensmalltalk-vm` repo has C exports of the VMs' source code (which are being developed within such VMs in SmallTalk), so that the VMs can be built without needing the VMs first. (Thus solving the bootstrap problem you mentioned, I hope?)

Strangely, there seem to be **two** tags for the Pharo 7.0 VM:
* [`pharo7.0.0`](https://github.com/OpenSmalltalk/opensmalltalk-vm/tree/pharo7.0.0) (currently pointing to OpenSmalltalk/opensmalltalk-vm@5a38b3483dc5c82c7ecc85a590fdf1b095377a1f)
* [`Pharo7.0.0`](https://github.com/OpenSmalltalk/opensmalltalk-vm/tree/Pharo7.0.0) (currently pointing to OpenSmalltalk/opensmalltalk-vm@234f27281b46dbddd03a70e70901c910a4754385)

Maybe you can find out which one of these (if any) is the "official" one and/or corresponds to the "PharoVM 7.0 for Linux" binary download available on <https://pharo.org/download>?
