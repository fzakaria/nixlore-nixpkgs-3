From: "robberer" <robberer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: add access syscall
Date: Thu, 29 Jan 2015 09:20:26 +0000
Message-ID: <5874.c71992931@nixpkgs.nixlore.dev>
In-Reply-To: <5874@nixpkgs.nixlore.dev>
References: <5874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5874#issuecomment-71992931
X-GitHub-Login: robberer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is a part of my work getting MOSIX running on NixOS. MOSIX has hardcoded paths in the binaries such as /usr/sbin . My goal was to intercept these access calls and rewrite PATH. This worked until MOSIX wants to use execve to start the binaries. Due to the lack of knowledge I wasn't able to create a proper execve syscall. Maybe MOSIX strips LD_PRELOAD out. Don't know. If nobody else is starting to write a new execve syscall to libredirect.c this PR is pretty much useless.

At the moment I simply let the module/systemd service create these links to /usr/sbin for me. It's not nice but at least it works. The drawback is that MOSIX probably will never land in the official nixpkgs repository this way.
