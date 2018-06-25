From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deja-dup:add dconf dependency
Date: Mon, 25 Jun 2018 14:52:13 +0000
Message-ID: <30271.c399980018@nixpkgs.nixlore.dev>
In-Reply-To: <30271@nixpkgs.nixlore.dev>
References: <30271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30271#issuecomment-399980018
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, that is what I mean. If you are building a desktop environment yourself, you need to select all the components your applications will need. Another example is the secret agent issue: applications need some password manager to store their passwords, but if they added GNOME Keyring to the `propagatedUserEnvPkgs` attribute, people using the application in environments other than GNOME would not be very happy.

It would be nice if Nix could warn you when you have one of the components missing – for example, the package expression could contain `requiredOptions = [ "programs.gsettings.enable" ];` and the module would assert that a backend is selected (though this would not work outside of NixOS)
