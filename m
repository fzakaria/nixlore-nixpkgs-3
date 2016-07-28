From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WebKitGtk needs an update
Date: Thu, 28 Jul 2016 13:35:57 +0000
Message-ID: <17308.c235896095@nixpkgs.nixlore.dev>
In-Reply-To: <17308@nixpkgs.nixlore.dev>
References: <17308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17308#issuecomment-235896095
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit REWRITE.

The problem is that if we were to follow https://webkitgtk.org/reference/webkit2gtk/stable/api-index-deprecated.html, we'll need to maintain:
- 2.6 (https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#WebKitNavigationPolicyDecision--modifiers , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#WebKitNavigationPolicyDecision--mouse-button , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#WebKitNavigationPolicyDecision--navigation-type , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#WebKitNavigationPolicyDecision--request , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#webkit-navigation-policy-decision-get-modifiers , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#webkit-navigation-policy-decision-get-mouse-button , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#webkit-navigation-policy-decision-get-navigation-type , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitNavigationPolicyDecision.html#webkit-navigation-policy-decision-get-request)
- 2.10 (https://webkitgtk.org/reference/webkit2gtk/stable/WebKitWebContext.html#WebKitWebContext--local-storage-directory , https://webkitgtk.org/reference/webkit2gtk/stable/WebKitWebContext.html#webkit-web-context-set-disk-cache-directory) 
- 2.12 (current stable)

And that still won't account for security issues. Just API changes.

As for the 2.4, Fedora (https://apps.fedoraproject.org/packages/webkitgtk/builds) and Ubuntu (https://launchpad.net/ubuntu/+source/webkitgtk) are still packaging and patching it so we could technically keep it up...

So, looking at potentially 4 branches of such a huge package, I say, dump it all and leave just 2.12.  Upstream already deleted references to the 2.10 security issues from their logs... Whose to say anything other then what they consider stable isn't vulnerable?

If packages can't keep up with upstream stable branch all the way back to 2.4, I say, drop them.
