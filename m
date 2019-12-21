From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: refactor with a wrapper
Date: Sat, 21 Dec 2019 16:42:08 +0000
Message-ID: <75247.c568194555@nixpkgs.nixlore.dev>
In-Reply-To: <75247@nixpkgs.nixlore.dev>
References: <75247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75247#issuecomment-568194555
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos : I've made some tests, and it seems we have a regression on gsettings. I'm investigating the cause.

**EDIT** : I managed to make it works again locally (I haven't committed since I do not want to touch your modification without being sure it fits the requirements).

Here are my steps to restore the expected behavior:

 1. Removed the `dontWrapGApps = true;`
 2. Rewrite the `postBuild` hook with the following content:

      ```
      wrapProgram $out/bin/sway --prefix PATH : "${swaybg}/bin"
      ${optionalString withGtkWrapper "wrapGAppsHook"}
      ```

I am not sure at all why it behaves this way
