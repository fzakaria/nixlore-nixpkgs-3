From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (discussion) gnunet package: uncontrolled patching of localhost to 127.0.0.1 has sideeffects
Date: Wed, 20 Nov 2019 12:40:32 +0000
Message-ID: <73793.c555986887@nixpkgs.nixlore.dev>
In-Reply-To: <73793@nixpkgs.nixlore.dev>
References: <73793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73793#issuecomment-555986887
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do neither, but it helps seeing if there's a difference.

It's been a while since I read the sandbox code of the nix daemon and related sources. Here are a couple of problems still existing in our code:

- Sometimes we require /tmp to exist as a directory in the tests (https://bugs.gnunet.org/view.php?id=5893)

- a gnunet user being member of gnunet must exist (iirc, not 100% sure for test suite right now)

- a gnunetdns group without members must exist

- as the tests have to run post install, some of the libexec binaries must be changed (one or all of u+s, owner, group depending on which binary). This is partially documented in https://git.gnunet.org/gnunet.git/tree/README#n208 but has to be fixed as i just found some duplication (previously this was in scripts which never ran correctly)

(By the way, Nixpkgs makes a great case for why installed tests would be great)
