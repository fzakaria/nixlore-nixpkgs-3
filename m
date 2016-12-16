From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: init at 1.14.2
Date: Fri, 16 Dec 2016 09:19:59 +0000
Message-ID: <21150.c267551271@nixpkgs.nixlore.dev>
In-Reply-To: <21150@nixpkgs.nixlore.dev>
References: <21150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21150#issuecomment-267551271
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I force-pushed a new branch that is cleansed from the previous mess and updates ding-libs to 0.6.0 and SSSD to the current stable release, 1.14.2. The most severe change is to how the NixOS nscd and SSSD modules are configured and interact, which will probably require a careful review.  
What's still left to do is adding an option to supply SSSD with configuration, insert the default configuration without which SSSD will refuse to run and figure out how to enable its [DBUS-specific bits](https://fedorahosted.org/sssd/wiki/DesignDocs/DBusResponder). Also, there seems to be a PAM module whose purpose I'm not sure of, yet - but it seems to be required by the default configuration. I'm also not sure how and whether to tackle the Kerberos plugins SSSD provides.
