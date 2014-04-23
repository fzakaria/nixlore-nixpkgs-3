From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MediaWiki fails to initialize the database
Date: Wed, 23 Apr 2014 20:40:52 +0000
Message-ID: <2366.c41211828@nixpkgs.nixlore.dev>
In-Reply-To: <2366@nixpkgs.nixlore.dev>
References: <2366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2366#issuecomment-41211828
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i tried this, but it didn't have much effect... 
  services.postgresql = {
    enable=true;
    package = pkgs.postgresql90;
    authentication = "local all all trust";
  };

probably because the authentication method trust will be added to the end of the file and the first line is taken.
