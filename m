From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Tue, 27 Nov 2018 04:18:53 +0000
Message-ID: <50900.c441901981@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-441901981
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Thank you for your continued interest. I think we are still not on the same page. Let me go through your points. You mention some of your preferred properties for `pythonPackages.drmaa`:

1. **To have a sensible default**. Every grid system will have its own different backend, the user will have to explicitly choose it to match what is running in their system. Having `libcondordrmaa` enabled by default will do nothing for a user if user is given a Slurm or SGE, or PBS, or GridWay, or some other system. Also, I think, DRMAA specification targets quite a specific niche of problems. So most of the software that use this API will be custom-made and there is not much room for user's ignorance in the first place here.
2. **To have a working default**. As I said before, I have no plans to implement HTCondor in NixOS, so having a default `libcondordrmaa` will not provide a working `pythonPackages.drmaa`.
3. **To avoid possible impurities**. It is a common pattern in nixpkgs to have software rely on environment variables to operate. For example, the `setupHook` in python will set PYTHONPATH accordingly so that python packages can work. User still can override that variable and impurely use different modules if they want, we don't treat this case as impurity. What you propose looks more like `python.withPackages` to me. That is another idiom that we also use in nixpkgs. It is also not my favourite.

Overall I'm not against your approach. I have some reservations because I'm not sure how it would work to wrap proprietary backends for it. At this point I can't really tell which way would be better here.
