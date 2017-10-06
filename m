From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] icinga2: init at 2.7.0
Date: Fri, 06 Oct 2017 00:45:50 +0000
Message-ID: <29577.c334629969@nixpkgs.nixlore.dev>
In-Reply-To: <29577@nixpkgs.nixlore.dev>
References: <29577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29577#issuecomment-334629969
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It builds successfully now, and the service runs, but running icinga2 node wizard it tries writing to `${pkgs.icinga2}/etc`. This can be set using CMAKE_INSTALL_SYSCONFDIR but the install scripts do more than just create directories for that path. If anyone has any suggestions on what can be done to make this work, I'm all ears.
