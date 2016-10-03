From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: workaround CVE-2016-2779
Date: Mon, 03 Oct 2016 00:32:12 +0000
Message-ID: <19175.c251006914@nixpkgs.nixlore.dev>
In-Reply-To: <19175@nixpkgs.nixlore.dev>
References: <19175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19175#issuecomment-251006914
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yikes. Can someone explain how this privilege escalation works? I'm fairly surprised that it works, as I thought `TIOCSTI` required `CAP_SYS_ADMIN` -- although `tty_ioctl(4)` doesn't mention such a requirement, I know I've seen many sources state that it require that capability. Is that understanding wrong? I would think that using e.g. `runuser` with a non-privileged user would drop that capability, thus preventing this from happening.

I did find the original report here, with further details: http://seclists.org/oss-sec/2016/q1/447

And some other related discussion: https://patchwork.kernel.org/patch/7892231/
