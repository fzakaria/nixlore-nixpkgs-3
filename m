From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Install gsettings schemas
Date: Thu, 17 Jan 2019 12:37:48 +0000
Message-ID: <54083.c455157409@nixpkgs.nixlore.dev>
In-Reply-To: <54083@nixpkgs.nixlore.dev>
References: <54083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54083#issuecomment-455157409
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, I already wrote the introspection code https://github.com/NixOS/nixpkgs/issues/33277#issuecomment-354689755, we only need to replace `--references` with `--requisites` and we can just wrap `dconf-editor` with it. GLib will resolve the conflicts automatically, since it basically traverses a linked list until it finds the required schema. Only disadvantage is the performance.
