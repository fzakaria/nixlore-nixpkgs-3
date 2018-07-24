From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Tue, 24 Jul 2018 21:12:18 +0000
Message-ID: <44047.c407553806@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-407553806
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm... I don't think it should have to be so much extra stuff. You should be able to reuse qtbase.patch and do something like [adding QTBASEDIR to `app_libpaths`].

*Shortened quote with what I understand of it.*

That would work fine for `qtbase`, but that won't add other plugin paths into the app's `app_libpaths`. There are ~150 packages (give or take for per-qt duplicates) packages providing plugins as per what Qt understands.
```
 $ nix-locate -1r qt-5.*plugins/.*so | grep -v '^(' | sort -u | wc -l
149
```
This does not only provide the platforms (like libqxcb), but also provides many *parts* for Qt applications to compose themselves with
```
 $ nix-locate -r qt-5.*plugins/.*so | grep -v '^(' | cut -b59- | cut -d'/' -f7- | sort | uniq | wc -l
1009
```
And as for *"You should be able to reuse qtbase.patch"*, this is already noted as things to do *(Merge with other qtbase patches? If not, at least rename the patch.)* As for right now, keeping the patch separate makes it easier for me to adjust as needed, and makes it easier to review (I hope).
