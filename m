From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl reload causes Prosody to read wrong configuration file
Date: Sun, 24 May 2020 18:05:58 +0000
Message-ID: <72367.c633268907@nixpkgs.nixlore.dev>
In-Reply-To: <72367@nixpkgs.nixlore.dev>
References: <72367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72367#issuecomment-633268907
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, thanks for the detailed report Stefan.

We recently heavily reworked this module (more details in
https://github.com/NixOS/nixpkgs/pull/86067 and in the unstable manual: https://hydra.nixos.org/build/119310661/download/2/nixos/index.html#module-services-prosody),
that being said, we did not back-ported these changes to 20.03, they
are currently living only in unstable.

I cannot reproduce the bug you're experiencing on unstable. That being
said, I did manage to reproduce this on 20.03. While I can see the same
error as you in the logs, the prosody server seems to use the right
certificate. (Note: I performed this repro in a NixOS VM test with 
self-signed certificates.)

The main difference between 20.03 and unstable here seems to be that
20.03 is still pinning prosody 0.11.3 while unstable is pinning 0.11.5.
I just read the 0.11.4 and 0.11.5 changelog, there's no mention of this
behaviour. That being said, this could have been fixed without appearing
in the changelog.

I don't think prosody is loading the builtin conf file
(/nix/store/xxxx-prosody-xxxx/etc/prosody.cfg.lua) in your case.
Instead, I think prosody is trying to load the certificates from the
specified path, using this nix store as a fallback mechanism. Note: I
did not observed this behaviour with the 0.11.5 version.

We reload prosody by sending SIGHUP to the running process using `kill
-HUP $MAINPID` as per suggested in https://issues.prosody.im/280. This
is also what Debian and Fedora are doing, I guess the problem is not
coming from here.

Now, what could you do?

Honestly, I think moving to unstable is the easiest option for you
here. You'll benefit from the module improvement and won't experience
the same bug.

If that's not an option for you, I'd like you to check whether or not
prosody is sending the right certificate to its peers.

In any case, I think we should backport
ce2a2afac79052b2d0286ff32996fe2097f0d8bfb. This version bump shouldn't
introduce any configuration change and may fix this bug. I'll open a
backport PR shortly.

Unrelated Note for OP: you could spare this letsencrypt key dance by
sharing the keys using a specific group:

  security.acme = {
    (snip)
    certs = {
      "example.com" = {
        allowKeysForGroup = true;
        group = "examplecomcertgr";
        (snip)
      };
    };
    (snip)
  };

  users = {
    groups.sslcertgr = {
      name = "examplecomcertgr";
      members = [ "prosody" ];
    };
