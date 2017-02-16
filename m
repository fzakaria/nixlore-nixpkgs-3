From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate KDE 4
Date: Thu, 16 Feb 2017 13:42:14 +0000
Message-ID: <15866.c280333035@nixpkgs.nixlore.dev>
In-Reply-To: <15866@nixpkgs.nixlore.dev>
References: <15866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15866#issuecomment-280333035
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While deprecating KDE4 as a DM seems warranted, I expect that removing it from repos may take a little while if we want to avoid application breakage. KDE5 Plasma only had their first LTS (5.8) in October 2016 (only ~4 months ago), and Solid's API was only fully broken out into KDE5 Frameworks reached what appears to be feature parity about a year go.

I haven't searched the packages to find out how much is updatable, but I'd expect:

* Some projects will be abandoned, and we'll either have to dump them or keep KDE4, since the API change is nontrivial. I think it'd make sense to just dump these as soon as this is clear.
* Some projects will intend to continue to depend on KDE4, for a variety of reasons. We'll have to decide whether any of these are worth keeping KDE4 for.
* Some projects will still be in the progress of updating to KDE5. I think it'd make sense to give these some amount of wiggle room with regards to depending on KDE4, since there will eventually be a path for NixOS users to keep using this application while still removing KDE5.
* Some may just be directly updatable, and should be updated :)

I think that probably the most important step moving forward would be for someone (not volunteering, sorry, busy) to triage dependent packages into these categories. A second step would be to take any packages in the second category (still maintained packages which intend to continue to depend on KDE4) and see if we can get stats from cache.nixos.org for how often they're still fetched to see how important they are to people, and whether any of them might merit keeping kde4.

Just glancing through the list of things @grahamc had to remove in his WIP attempt:

* Calligra dropped support for four of its applications in its KDE 5 release (for reasons unrelated to KDE 5)
* If even one person is using `kmymoney`, and we nuke it, that person will probably be very cross with us.
* If `kdenlive` is dependent on KDE 4, we're shipping an outdated version.

tl;dr:
I think we need to check impact methodically per package before just trying to pull KDE 4-as-a-dependency.
