From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-wrapper: add missing gstreamer plugins
Date: Fri, 05 Dec 2014 16:07:24 +0000
Message-ID: <5233.c65810903@nixpkgs.nixlore.dev>
In-Reply-To: <5233@nixpkgs.nixlore.dev>
References: <5233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5233#issuecomment-65810903
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use hooks to simplify this, so it's enough to add required plugins to (propagated)`buildInputs`, and then a var gets defined automagically, so it's enough to just use it like:

```
--prefix GST_PLUGIN_SYSTEM_PATH : "$GST_PLUGIN_SYSTEM_PATH"
```

You can find several particular usages by "git grep GST_PLUGIN_" (some for 0.10 and some for 1.0).
