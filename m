From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Thu, 30 Jan 2020 09:50:10 +0000
Message-ID: <78810.r350658589@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#pullrequestreview-350658589
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beautiful!
Only thing I noticed is the package tests fail.
```
Failures:

  1) Auth::RegistrationsController POST #create approval-based registrations with valid invite creates user
     Failure/Error: expect(user.locale).to eq(accept_language)

       expected: "sr-Latn"
            got: "sr"

       (compared using ==)
     # ./spec/controllers/auth/registrations_controller_spec.rb:197:in `block (4 levels) in <top (required)>'
     # ./spec/controllers/auth/registrations_controller_spec.rb:177:in `block (4 levels) in <top (required)>'
     # ./spec/controllers/auth/registrations_controller_spec.rb:9:in `block (3 levels) in <top (required)>'
     # ./spec/controllers/auth/registrations_controller_spec.rb:87:in `block (3 levels) in <top (required)>'

Finished in 8 minutes 47 seconds (files took 34.99 seconds to load)
2430 examples, 1 failure, 9 pending

Failed examples:

rspec ./spec/controllers/auth/registrations_controller_spec.rb:193 # Auth::RegistrationsController POST #create approval-based registrations with valid invite creates user

Randomized with seed 15353


error: command `su - tester -c 'cd mastodon; rspec --no-color'` failed (exit code 1)
```
Oh and Aarch64 build is failing, I suggest you just remove it from the supported architectures for now.
```
LoadError: /nix/store/wisk11g6scq2cbsi5ifxx10lq19j47il-mastodon-gems-3.0.1/lib/ruby/gems/2.6.0/gems/stackprof-0.2.12/lib/stackprof/stackprof.so: undefined symbol: pthread_atfork - /nix/store/wisk11g6scq2cbsi5ifxx10lq19j47il-mastodon-gems-3.0.1/lib/ruby/gems/2.6.0/gems/stackprof-0.2.12/lib/stackprof/stackprof.so
```
