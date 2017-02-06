From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vint: init at 0.3.11
Date: Mon, 06 Feb 2017 23:23:11 +0000
Message-ID: <22497.c277847374@nixpkgs.nixlore.dev>
In-Reply-To: <22497@nixpkgs.nixlore.dev>
References: <22497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22497#issuecomment-277847374
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the temporary path chosen to build this library adds a prefix, which exceeds the character limit of OSX for unix socket paths. One option could be to ignore this test conditionally on OSX by renaming the test methods: ex.: `test_is_socket_true` -> `skip_test_is_socket_true`.
