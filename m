From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: My DNS setup no longer works.
Date: Mon, 06 Mar 2017 08:25:44 +0000
Message-ID: <23431.c284331271@nixpkgs.nixlore.dev>
In-Reply-To: <23431@nixpkgs.nixlore.dev>
References: <23431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23431#issuecomment-284331271
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd service does not apply any seccomp rules, but bind is linked against `libseccomp`. The question is which seccomp rule is violated here. For the meantime I can only suggest to use a different resolver. Bind is a pretty complex error prone software for this simple task. Unbound or dnsmasq are usually easier to handle
