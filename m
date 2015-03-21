From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE4 libraries duplication/inconsistency
Date: Sat, 21 Mar 2015 19:19:58 +0000
Message-ID: <6883.c84429175@nixpkgs.nixlore.dev>
In-Reply-To: <6883@nixpkgs.nixlore.dev>
References: <6883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6883#issuecomment-84429175
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<blockquote>
Since as you have mentioned, KDE4 code will be phased out of kdeApps, there shouldn't be much KDE4 related maintenance other than updating the kde4.kdelibs version when a new version is released, and removing all kde4 dependencies in kdeApps as KDE4 is phased out.
</blockquote>

The KDE4 dependencies are going away, but the packages are not; they are just being replaced by their KDE5 versions as they become available. You are suggesting that we manually remove all the KDE4 packages from `kdeApps`, then manually add them all back when they become available in KDE5. Meanwhile, the KDE4 versions are receiving bugfixes, so we would need to be updating the `kde4` versions.

<blockquote>
Manual changes to the auto-generated KDE4 manifest are fine because there presumably won't be another full KDE4 release - they aren't a maintenance burden.
</blockquote>

They are a maintenance burden, because someone has to do them.

<blockquote>
KDE4 apps in kdeApps get to rely on the stable kde4 expressions for their dependencies, instead of having to rewrite them.
</blockquote>

I don't understand this comment. Who is rewriting what?

<blockquote>
I don't think we should worry about breaking any KDE4 apps with the kdelibs updates, after all kdelibs updates should be fully backward compatible.
</blockquote>

Yes, I agree updating kdelibs won't break anything. As we speak, I am updating `kde4` so there will only be one version of kdelibs on the system. But, I don't need to (and I'm not going to) remove anything from `kdeApps` to do this.

I also suspect that updating kdelibs everywhere will fix the style problem. KDE and Qt are extremely sensitive to having multiple versions around. This may be why you see this issue and I don't, but I won't know until everything finishes building.
