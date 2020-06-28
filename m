From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql-workbench complains about missing org.freedesktop.secrets service
Date: Sun, 28 Jun 2020 16:02:43 +0000
Message-ID: <59833.c650786182@nixpkgs.nixlore.dev>
In-Reply-To: <59833@nixpkgs.nixlore.dev>
References: <59833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59833#issuecomment-650786182
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the issue comes up regularly – just search for dconf in the issue tracker :neutral_face: But there is currently no solution.

The problem is that services need to be installed globally, which is not really compatible with Nix philosophy. — Well, we could build apps wrapped in a container with all its service dependencies but there are downsides to that, see https://github.com/NixOS/nixpkgs/issues/73880#issuecomment-557490704. Or we could have packages declare the service dependencies and than have NixOS check that the services are installed, see https://github.com/NixOS/nixpkgs/issues/52777#issuecomment-449866799

I am not aware of any discussion of this problem. Maybe people just do not consider the added complexity worth the effort, given that it mainly afflicts desktop installations. Or maybe it was discussed before my time or I just missed it. It would be good to (re-)open the discussion, would you like to start a discourse thread?
