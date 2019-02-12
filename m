From: "KnairdA" <KnairdA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocs: init at 18.12.0
Date: Tue, 12 Feb 2019 11:14:47 +0000
Message-ID: <55584.c462719826@nixpkgs.nixlore.dev>
In-Reply-To: <55584@nixpkgs.nixlore.dev>
References: <55584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55584#issuecomment-462719826
X-GitHub-Login: KnairdA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the explanation. I added the required plugin paths using `wrapProgram` and it now works even when `PATH` and `QT_PLUGIN_PATH` are undefined in the environment. I first tried testing this in a pure `nix-shell` but the GUI could not be initialized (setting `DISPLAY` was not enough to fix this).

Any suggestions on how to quickly obtain a more minimal environment? Weirdly my desktop environment doesn't explicitly use any part of KDE but the relevant paths seem to have leaked in via some other way.
