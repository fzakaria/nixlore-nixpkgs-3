From: "martinvahi" <martinvahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive crashes on startup
Date: Mon, 07 Dec 2015 08:39:35 +0000
Message-ID: <10857.c162448745@nixpkgs.nixlore.dev>
In-Reply-To: <10857@nixpkgs.nixlore.dev>
References: <10857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10857#issuecomment-162448745
X-GitHub-Login: martinvahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank You for the answer, but as of 2015_12_07 my conclusion with the Nix package manager and with anything that depends on the Nix and many other package managers and package collections is that different people have very different working styles and very different wishes and personal demands to the tools that they use and some people tolerate a situation, where their tools work only in some, exceptional cases, more than others. By nature I'm a kind of guy, who will literally loose gray cells, when my tools work only on some exceptional cases. For example, when Windows had its heyday and the "blue screen of death" could come at any moment, when I was editing a document and haven't pumped the Ctrl-S yet, I felt really uncomfortable. I do not yell or slam keyboards or anything like that, but unreliable tools that just break at any moment when I need them to work DISTURB ME EXTREMELY. Yet, I have noticed that that is not the case with most other people around me. I hear the expression, "it is OK, if the software works ONLY in circumstances X,Y,W", if not all the time, then certainly too often for my taste.

Now, if You are wondering, whether I realize that GitHub bug reporting systems are not the place, where people prefer to read philosophy, then my answer is that before choosing a technical solution one has to answer the question WHY to WANT requirements R1,R2,..,Rn. There is a REASON, why we write software in stead of doing drugs or just spending all our days fishing or hunting. _(Fishing and hunting as activities are OK and fisherman profession is a noble profession, but as hobbies too much of them might not be the right choice, specially if the amount of caught fish or game is not enough to feed other people.)_ My religious belief about engineering disciplines contains the idea that what I spend the most valuable hours of my life on, must be reliable and serve its end-users and save the end-users from harm as much as possible. Think of ergonomics. What's the point of spending a lot of effort on curing various injuries, when the injuries could be prevented by proper engineering at the first stage? Titanic and its evacuation planning, anyone?

I see gaming as a form of learning, even for the first-person-shooters, because actually it is partly possible to use the same strategies there that are used in Chess, but when there is not even that type of gaming involved, where users have a lot of choices, then those 2 hours that the end user spends on crappy software might be extremely valuable for doing something that the person might regret not doing at its death bed. Engineering is financially feasible only, if every engineer serves a lot of end users. If the life-hours that are lost by multiple end users due to shoddy engineering are summed up, then it might turn out that a murderer destroys less life-hours than some well respected engineer. There is the argument that engineers have also their limits, just like doctors, who have a morgue ready at every hospital, but there is a difference between sloppy-ness and lack of capabilities and as of 2015_12 I'm deeply convinced that most of the sloppy-ness can be evaluated ONLY by the engineer himself, not anybody else. People, who are not skilled at a discipline, like business people versus IT, do not have any chance to evaluate anything at all, except that they have a fine opportunity to make a fool of themselves. Therefore, the responsibility of saving the life-hours of other people relies MOSTLY on every engineer themselves.

So, that's part of the standards that, I'm not saying that I am able to live by, but I'm certainly saying that I PURSUE. To create robust solutions for others, I must use robust components in my solutions, which sets limits to what I can use and what I can not use.

What regards to package management systems and package collections, then as of 2015_12 it seems to me that there are no good solutions. It seems to me that the most promising operating system is the [Gnode OS](http://genode.org/) and what regards to package collections then I came to a conclusion that I must create my own software so that every component always references its dependencies by a specific version, id est, NEVER reference something by
```
<my nice dependency folklore name>_newest
```
but always reference by
```
<my nice dependency folklore name>_concrete_version_foo
```
If different versions of the same component must be used in a single application, then the application must consist of multiple operating system processes, different processes load different versions of the common component. In case of team-work in no event does one developer edit the code of the other, but different developers run their creations in different operating system processes, unless the owner of the code really trusts the other persons knowledge, working style, intentions. Given the fact that nobody is able to learn everything, it is necessary to use software components that have been written by domain experts. For example, astrophysicists like Fortran, statistics experts like R, some operating system experts might like Ada, so on and so forth. So, I think that I'll stick with my previous, 2, ideas that I described at my blog:
- [Bablel Architecture](http://martin.softf1.com/g/yellow_soap_opera_blog/babel-architecture-version-0)
- [Automated Debugging](http://martin.softf1.com/g/yellow_soap_opera_blog/the-future-of-security-audits-episode-0)

As of 2015_12 I do not have the full infrastructure for actually using those ideas, but at least I have an answer about what to pursue, what will ultimately work.

Thank You for reading this long, philosophical, text and
I hope that I did not waste Your life-minutes with it. :-)
