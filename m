From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Sun, 29 Mar 2020 18:21:34 +0000
Message-ID: <83410.c605678242@nixpkgs.nixlore.dev>
In-Reply-To: <83410@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#issuecomment-605678242
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stupid question from a GTK noob here: why do we need to wrap the binary
to add these schema in the first place?

The appimageTools.wrapType2 function we're using in this package is in
charge of creating an FHS env containing among other things GTK3.

Ain't this FHS environment supposed to provide the
${gtk3}/share/gsettings-schemas/* schemas? Why are we missing them there?

Is there a particular reason why we rather should wrap this particular
binary instead of adding these schemas directly in the
appimageTools.wrapType2 function, thus making sure we won't end up
facing the same issue in other appImage bindists?
