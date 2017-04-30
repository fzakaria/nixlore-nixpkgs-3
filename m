From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot link to binary
Date: Sun, 30 Apr 2017 12:15:03 +0000
Message-ID: <25284.c298228798@nixpkgs.nixlore.dev>
In-Reply-To: <25284@nixpkgs.nixlore.dev>
References: <25284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25284#issuecomment-298228798
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, by looking at the inputs I assumed it was supposed to be using gnome2's `libgnome-keyring` and I'm guessing that's not compatible with gnome3 keyring daemon and its interface. Try changing:

```
     wrapProgram $out/usr/share/nylas-mail/nylas \
      --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${libgnome_keyring}/lib";
```

to:

```
     wrapProgram $out/usr/share/nylas-mail/nylas \
      --set LD_LIBRARY_PATH "${xorg.libxkbfile}/lib:${gnome3.libgnome_keyring}/lib";
```

With that change I get a prompt about creating a new keyring and seems to save the credentials successfully.
