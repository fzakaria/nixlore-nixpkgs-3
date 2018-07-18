From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: option proposal: programs.defaultBrowser = "${pkgs.firefox}/bin/firefox";
Date: Wed, 18 Jul 2018 12:35:10 +0000
Message-ID: <43733.c405915174@nixpkgs.nixlore.dev>
In-Reply-To: <43733@nixpkgs.nixlore.dev>
References: <43733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43733#issuecomment-405915174
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The standard solution for default browser is associating `x-scheme-handler/http`. Perhaps we need a NixOS module for [MIME apps spec](https://specifications.freedesktop.org/mime-apps-spec/mime-apps-spec-latest.html).

Actually, what GNOME Control Center does, it finds applications that support the `http` handler and associate the selected application with all the MIME types it lists in the desktop file. We would probably want something more granular.
