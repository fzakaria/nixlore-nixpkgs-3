From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix GTK dependencies in wrappers
Date: Thu, 23 Mar 2017 23:50:51 +0000
Message-ID: <24133.c288894524@nixpkgs.nixlore.dev>
In-Reply-To: <24133@nixpkgs.nixlore.dev>
References: <24133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24133#issuecomment-288894524
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Really not sure, it _should_ matter -- maybe Qt 5.7 doesn't use file chooser dialogs from GTK so the problem doesn't trigger?

Still, there are other places where GTK uses dconf and it could manifest itself somewhere. so let's be on the safe side (this shouldn't break anything, only grow closure size :D).
