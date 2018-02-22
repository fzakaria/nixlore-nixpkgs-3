From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [request] readline module
Date: Thu, 22 Feb 2018 09:22:41 +0000
Message-ID: <33993.c367617744@nixpkgs.nixlore.dev>
In-Reply-To: <33993@nixpkgs.nixlore.dev>
References: <33993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33993#issuecomment-367617744
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can always use this approach for example:

    environment.etc."inputrc".text = ''
      set editing-mode vi
      set bell-style none

      set meta-flag on
      set input-meta on
      set convert-meta off
      set output-meta on
    '';

It'll override the default option default that bash sets. Generally there are no explicit "options" for simply writing files in /etc, you simply set them.
