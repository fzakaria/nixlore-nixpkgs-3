From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libreoffice constant high cpu usage.
Date: Sun, 15 Apr 2018 06:34:15 +0000
Message-ID: <37703.c381383784@nixpkgs.nixlore.dev>
In-Reply-To: <37703@nixpkgs.nixlore.dev>
References: <37703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37703#issuecomment-381383784
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so a fake system bus is not needed when session bus exists, and is even actively harmful. I think I have pushed a fix to `master` (only the wrapper is rebuilt) to ignore the idea of system bus completely, could you try it? It works on my no-running-DBus system.
