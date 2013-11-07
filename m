From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 07 Nov 2013 10:13:47 +0000
Message-ID: <1157.c27951101@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-27951101
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, maybe b579f4fd5c7355f22fde853e90fa160f89514b2a is the reason why the deployment target isn't recognized ... 

I'm beginning to feel like the best way to deal with this situation for now is to just remove the use of `-rpath`. :-(

@nougad, please try [this patch](https://github.com/peti/nixpkgs/commit/5078ac97dc315aead659f704891776ebda52a4da.patch). That one should fix the build for good, possibly at the expense of breaking shared library support, though.
