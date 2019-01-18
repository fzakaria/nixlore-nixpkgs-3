From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib.setupHook: fix gsettings-schemas location
Date: Fri, 18 Jan 2019 03:02:53 +0000
Message-ID: <54130.c455411566@nixpkgs.nixlore.dev>
In-Reply-To: <54130@nixpkgs.nixlore.dev>
References: <54130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54130#issuecomment-455411566
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`comm -12 <(git grep -l pygtk | sort) <(git grep -l appindicator | sort)` indicates we do not really use pygtk with libappindicator. Also since pygtk uses GTK2, it does not make much sense to include it for GTK3 version of libappindicator. I would just drop thy python bindings.
