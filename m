From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Tue, 24 Jul 2018 20:06:32 +0000
Message-ID: <44047.c407534704@nixpkgs.nixlore.dev>
In-Reply-To: <44047@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#issuecomment-407534704
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm... I don't think it should have to be so much extra stuff. You should be able to reuse qtbase.patch and do something like:

```
app_libpaths->append(#QTBASEDIR "/lib"));
```

Here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.11/qtbase.patch#L893

and a definition for QTBASEDIR here:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/modules/qtbase.nix#L186

On closure size, I actually don't think this will have a huge effect. IIRC qtbase is leaking into it anyway so I wouldn't worry about it much:

```
$ nix why-depends /nix/store/b9pqh1m7a5rdfl6khn6zb38w2m9qc58a-wireshark-qt-2.4.7 /nix/store/jlci4w1ssyspjv0waz0z7lzbgiy9svhp-qtbase-5.10.1-dev
/nix/store/b9pqh1m7a5rdfl6khn6zb38w2m9qc58a-wireshark-qt-2.4.7
╚═══bin/wireshark: …ber in DLT sentence../nix/store/jlci4w1ssyspjv0waz0z7lzbgiy9svhp-qtbase-5.10.1-dev/include/QtCor…
    => /nix/store/jlci4w1ssyspjv0waz0z7lzbgiy9svhp-qtbase-5.10.1-dev
```
