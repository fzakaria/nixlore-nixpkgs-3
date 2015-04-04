From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby Bundix does not build on HEAD (maybe non-deterministic build?)
Date: Sat, 04 Apr 2015 22:49:19 +0000
Message-ID: <7171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7171
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the error message:

```
output path ‘/nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export’ should have r:sha256 hash ‘1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68’, instead has ‘0q7cjmz1fsrw3yfsr3h274qjamwnw01xgaqq3h5cjbqlrni4iq7k’
cannot build derivation ‘/nix/store/jax9rqzrp6aq8q5jjxdavagp7mqgcbgn-ruby-2.1.3-p0-bundler-HEAD.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h04qx4xj9x6c6gawqp3d62hxd1cdrjjn-bundix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/h04qx4xj9x6c6gawqp3d62hxd1cdrjjn-bundix.drv’ failed
```

Here's the full log:

```
~/p/nixpkgs (master)$ git rev-parse HEAD
abf330a79aa4bb10b23c729e553cfa9688b0b1c3
~/p/nixpkgs (master)$ uname -a
Linux rtmnix 3.14.36 #1-NixOS SMP Thu Jan 1 00:00:01 UTC 1970 x86_64 GNU/Linux
~/p/nixpkgs (master)$ nix-shell -I . -p bundix --pure
these derivations will be built:
  /nix/store/n7405xxvann2xqb1xh1rwk4gk7mmvjqz-git-export.drv
  /nix/store/jax9rqzrp6aq8q5jjxdavagp7mqgcbgn-ruby-2.1.3-p0-bundler-HEAD.drv
  /nix/store/h04qx4xj9x6c6gawqp3d62hxd1cdrjjn-bundix.drv
building path(s) ‘/nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export’
exporting https://github.com/bundler/bundler.git (rev a2343c9eabf5403d8ffcbca4dea33d18a60fc157) into /nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export
Initialized empty Git repository in /nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export/.git/
remote: Counting objects: 42487, done.        
remote: Compressing objects: 100% (162/162), done.        
remote: Total 42487 (delta 3), reused 150 (delta 0), pack-reused 42325        
Receiving objects: 100% (42487/42487), 16.56 MiB | 6.08 MiB/s, done.
Resolving deltas: 100% (22164/22164), done.
From https://github.com/bundler/bundler
 * [new branch]      0-8-stable -> origin/0-8-stable
 * [new branch]      0-9-stable -> origin/0-9-stable
 * [new branch]      1-0-stable -> origin/1-0-stable
 * [new branch]      1-1-stable -> origin/1-1-stable
 * [new branch]      1-2-stable -> origin/1-2-stable
 * [new branch]      1-3-stable -> origin/1-3-stable
 * [new branch]      1-5-stable -> origin/1-5-stable
 * [new branch]      1-6-stable -> origin/1-6-stable
 * [new branch]      1-7-stable -> origin/1-7-stable
 * [new branch]      1-8-stable -> origin/1-8-stable
 * [new branch]      1-9-stable -> origin/1-9-stable
 * [new branch]      1-99-dev   -> origin/1-99-dev
 * [new branch]      171        -> origin/171
 * [new branch]      2-0-dev    -> origin/2-0-dev
 * [new branch]      2-0-dev-archived -> origin/2-0-dev-archived
 * [new branch]      2813-fix-self-dependency-bug -> origin/2813-fix-self-dependency-bug
 * [new branch]      autobundle -> origin/autobundle
 * [new branch]      checksum   -> origin/checksum
 * [new branch]      dont_run_git_commands_during_runtime -> origin/dont_run_git_commands_during_runtime
 * [new branch]      execless   -> origin/execless
 * [new branch]      fetchers_fetchers_everywhere -> origin/fetchers_fetchers_everywhere
 * [new branch]      fix-backtracking-from-child -> origin/fix-backtracking-from-child
 * [new branch]      fix-bug-with-bundle-cache-erroring -> origin/fix-bug-with-bundle-cache-erroring
 * [new branch]      fix-thread-safety-parallel-install -> origin/fix-thread-safety-parallel-install
 * [new branch]      fix-worker-cleanup-error -> origin/fix-worker-cleanup-error
 * [new branch]      fix-worker-index-jruby -> origin/fix-worker-index-jruby
 * [new branch]      fix_missing_gem_dir -> origin/fix_missing_gem_dir
 * [new branch]      gem_tasks  -> origin/gem_tasks
 * [new branch]      gemfile_hashing -> origin/gemfile_hashing
 * [new branch]      gh-pages   -> origin/gh-pages
 * [new branch]      make-paralle-fetch-jruby -> origin/make-paralle-fetch-jruby
 * [new branch]      master     -> origin/master
 * [new branch]      molinillo  -> origin/molinillo
 * [new branch]      new-index  -> origin/new-index
 * [new branch]      old-gem-version -> origin/old-gem-version
 * [new branch]      parallel_threads -> origin/parallel_threads
 * [new branch]      platforms  -> origin/platforms
 * [new branch]      refactor-resolver -> origin/refactor-resolver
 * [new branch]      removing_the_spec_gil -> origin/removing_the_spec_gil
 * [new branch]      retry_network -> origin/retry_network
 * [new branch]      rubygems22_exts -> origin/rubygems22_exts
 * [new branch]      seg-force  -> origin/seg-force
 * [new branch]      sources    -> origin/sources
 * [new branch]      test_default_gems -> origin/test_default_gems
 * [new branch]      travis-docker -> origin/travis-docker
 * [new branch]      unsupported_sources -> origin/unsupported_sources
 * [new branch]      user_agent -> origin/user_agent
 * [new branch]      user_agent2 -> origin/user_agent2
 * [new tag]         v1.1.5     -> v1.1.5
 * [new tag]         v1.2.5     -> v1.2.5
 * [new tag]         v1.6.9     -> v1.6.9
 * [new tag]         v1.7.14    -> v1.7.14
 * [new tag]         v1.8.6     -> v1.8.6
 * [new tag]         0.3.1      -> 0.3.1
 * [new tag]         0.4.0      -> 0.4.0
 * [new tag]         0.4.1      -> 0.4.1
 * [new tag]         0.5.0      -> 0.5.0
 * [new tag]         0.6.0      -> 0.6.0
 * [new tag]         0.7.0      -> 0.7.0
 * [new tag]         0.7.2      -> 0.7.2
 * [new tag]         0.8.0      -> 0.8.0
 * [new tag]         0.8.2      -> 0.8.2
 * [new tag]         0.8.5      -> 0.8.5
 * [new tag]         0.9.10     -> 0.9.10
 * [new tag]         0.9.11     -> 0.9.11
 * [new tag]         0.9.12     -> 0.9.12
 * [new tag]         0.9.13     -> 0.9.13
 * [new tag]         0.9.14     -> 0.9.14
 * [new tag]         0.9.15     -> 0.9.15
 * [new tag]         0.9.16     -> 0.9.16
 * [new tag]         0.9.17     -> 0.9.17
 * [new tag]         0.9.18     -> 0.9.18
 * [new tag]         0.9.19     -> 0.9.19
 * [new tag]         0.9.20     -> 0.9.20
 * [new tag]         0.9.21     -> 0.9.21
 * [new tag]         0.9.22     -> 0.9.22
 * [new tag]         0.9.23     -> 0.9.23
 * [new tag]         0.9.24     -> 0.9.24
 * [new tag]         0.9.25     -> 0.9.25
 * [new tag]         0.9.26     -> 0.9.26
 * [new tag]         0.9.3      -> 0.9.3
 * [new tag]         0.9.4      -> 0.9.4
 * [new tag]         0.9.5      -> 0.9.5
 * [new tag]         0.9.6      -> 0.9.6
 * [new tag]         0.9.7      -> 0.9.7
 * [new tag]         0.9.8      -> 0.9.8
 * [new tag]         0.9.9      -> 0.9.9
 * [new tag]         1.0.0      -> 1.0.0
 * [new tag]         1.0.0.beta.1 -> 1.0.0.beta.1
 * [new tag]         1.0.0.beta.10 -> 1.0.0.beta.10
 * [new tag]         1.0.0.beta.2 -> 1.0.0.beta.2
 * [new tag]         1.0.0.beta.3 -> 1.0.0.beta.3
 * [new tag]         1.0.0.beta.4 -> 1.0.0.beta.4
 * [new tag]         1.0.0.beta.5 -> 1.0.0.beta.5
 * [new tag]         1.0.0.beta.6 -> 1.0.0.beta.6
 * [new tag]         1.0.0.beta.7 -> 1.0.0.beta.7
 * [new tag]         1.0.0.beta.8 -> 1.0.0.beta.8
 * [new tag]         1.0.0.beta.9 -> 1.0.0.beta.9
 * [new tag]         1.0.0.rc.1 -> 1.0.0.rc.1
 * [new tag]         1.0.0.rc.2 -> 1.0.0.rc.2
 * [new tag]         1.0.0.rc.3 -> 1.0.0.rc.3
 * [new tag]         1.0.0.rc.4 -> 1.0.0.rc.4
 * [new tag]         1.0.0.rc.5 -> 1.0.0.rc.5
 * [new tag]         1.0.0.rc.6 -> 1.0.0.rc.6
 * [new tag]         v0.9.0     -> v0.9.0
 * [new tag]         v0.9.0.pre3 -> v0.9.0.pre3
 * [new tag]         v0.9.0.pre4 -> v0.9.0.pre4
 * [new tag]         v0.9.0.pre5 -> v0.9.0.pre5
 * [new tag]         v1.0.0     -> v1.0.0
 * [new tag]         v1.0.1     -> v1.0.1
 * [new tag]         v1.0.10    -> v1.0.10
 * [new tag]         v1.0.11    -> v1.0.11
 * [new tag]         v1.0.12    -> v1.0.12
 * [new tag]         v1.0.13    -> v1.0.13
 * [new tag]         v1.0.14    -> v1.0.14
 * [new tag]         v1.0.15    -> v1.0.15
 * [new tag]         v1.0.16    -> v1.0.16
 * [new tag]         v1.0.17    -> v1.0.17
 * [new tag]         v1.0.18    -> v1.0.18
 * [new tag]         v1.0.19.rc -> v1.0.19.rc
 * [new tag]         v1.0.2     -> v1.0.2
 * [new tag]         v1.0.20    -> v1.0.20
 * [new tag]         v1.0.20.rc -> v1.0.20.rc
 * [new tag]         v1.0.21    -> v1.0.21
 * [new tag]         v1.0.21.rc -> v1.0.21.rc
 * [new tag]         v1.0.22    -> v1.0.22
 * [new tag]         v1.0.3     -> v1.0.3
 * [new tag]         v1.0.4     -> v1.0.4
 * [new tag]         v1.0.5     -> v1.0.5
 * [new tag]         v1.0.6     -> v1.0.6
 * [new tag]         v1.0.7     -> v1.0.7
 * [new tag]         v1.0.8     -> v1.0.8
 * [new tag]         v1.0.9     -> v1.0.9
 * [new tag]         v1.1.0     -> v1.1.0
 * [new tag]         v1.1.1     -> v1.1.1
 * [new tag]         v1.1.2     -> v1.1.2
 * [new tag]         v1.1.3     -> v1.1.3
 * [new tag]         v1.1.pre   -> v1.1.pre
 * [new tag]         v1.1.pre.1 -> v1.1.pre.1
 * [new tag]         v1.1.pre.10 -> v1.1.pre.10
 * [new tag]         v1.1.pre.2 -> v1.1.pre.2
 * [new tag]         v1.1.pre.3 -> v1.1.pre.3
 * [new tag]         v1.1.pre.4 -> v1.1.pre.4
 * [new tag]         v1.1.pre.5 -> v1.1.pre.5
 * [new tag]         v1.1.pre.6 -> v1.1.pre.6
 * [new tag]         v1.1.pre.7 -> v1.1.pre.7
 * [new tag]         v1.1.pre.8 -> v1.1.pre.8
 * [new tag]         v1.1.pre.9 -> v1.1.pre.9
 * [new tag]         v1.1.rc    -> v1.1.rc
 * [new tag]         v1.1.rc.2  -> v1.1.rc.2
 * [new tag]         v1.1.rc.3  -> v1.1.rc.3
 * [new tag]         v1.1.rc.4  -> v1.1.rc.4
 * [new tag]         v1.1.rc.5  -> v1.1.rc.5
 * [new tag]         v1.1.rc.6  -> v1.1.rc.6
 * [new tag]         v1.1.rc.7  -> v1.1.rc.7
 * [new tag]         v1.1.rc.8  -> v1.1.rc.8
 * [new tag]         v1.2.0     -> v1.2.0
 * [new tag]         v1.2.0.pre -> v1.2.0.pre
 * [new tag]         v1.2.0.pre.1 -> v1.2.0.pre.1
 * [new tag]         v1.2.0.rc  -> v1.2.0.rc
 * [new tag]         v1.2.0.rc.2 -> v1.2.0.rc.2
 * [new tag]         v1.2.1     -> v1.2.1
 * [new tag]         v1.2.2     -> v1.2.2
 * [new tag]         v1.2.3     -> v1.2.3
 * [new tag]         v1.2.4     -> v1.2.4
 * [new tag]         v1.3.0     -> v1.3.0
 * [new tag]         v1.3.0.pre -> v1.3.0.pre
 * [new tag]         v1.3.0.pre.2 -> v1.3.0.pre.2
 * [new tag]         v1.3.0.pre.3 -> v1.3.0.pre.3
 * [new tag]         v1.3.0.pre.4 -> v1.3.0.pre.4
 * [new tag]         v1.3.0.pre.5 -> v1.3.0.pre.5
 * [new tag]         v1.3.0.pre.6 -> v1.3.0.pre.6
 * [new tag]         v1.3.0.pre.7 -> v1.3.0.pre.7
 * [new tag]         v1.3.0.pre.8 -> v1.3.0.pre.8
 * [new tag]         v1.3.1     -> v1.3.1
 * [new tag]         v1.3.2     -> v1.3.2
 * [new tag]         v1.3.3     -> v1.3.3
 * [new tag]         v1.3.4     -> v1.3.4
 * [new tag]         v1.3.5     -> v1.3.5
 * [new tag]         v1.3.6     -> v1.3.6
 * [new tag]         v1.4.0.pre.1 -> v1.4.0.pre.1
 * [new tag]         v1.4.0.pre.2 -> v1.4.0.pre.2
 * [new tag]         v1.4.0.rc.1 -> v1.4.0.rc.1
 * [new tag]         v1.5.0     -> v1.5.0
 * [new tag]         v1.5.0.rc.1 -> v1.5.0.rc.1
 * [new tag]         v1.5.0.rc.2 -> v1.5.0.rc.2
 * [new tag]         v1.5.1     -> v1.5.1
 * [new tag]         v1.5.2     -> v1.5.2
 * [new tag]         v1.5.3     -> v1.5.3
 * [new tag]         v1.6.0     -> v1.6.0
 * [new tag]         v1.6.0.pre.1 -> v1.6.0.pre.1
 * [new tag]         v1.6.0.pre.2 -> v1.6.0.pre.2
 * [new tag]         v1.6.0.rc  -> v1.6.0.rc
 * [new tag]         v1.6.0.rc2 -> v1.6.0.rc2
 * [new tag]         v1.6.1     -> v1.6.1
 * [new tag]         v1.6.2     -> v1.6.2
 * [new tag]         v1.6.3     -> v1.6.3
 * [new tag]         v1.6.4     -> v1.6.4
 * [new tag]         v1.6.5     -> v1.6.5
 * [new tag]         v1.6.6     -> v1.6.6
 * [new tag]         v1.6.7     -> v1.6.7
 * [new tag]         v1.6.8     -> v1.6.8
 * [new tag]         v1.7.0     -> v1.7.0
 * [new tag]         v1.7.1     -> v1.7.1
 * [new tag]         v1.7.1.pre -> v1.7.1.pre
 * [new tag]         v1.7.1.pre.2 -> v1.7.1.pre.2
 * [new tag]         v1.7.1.pre.3 -> v1.7.1.pre.3
 * [new tag]         v1.7.10    -> v1.7.10
 * [new tag]         v1.7.11    -> v1.7.11
 * [new tag]         v1.7.12    -> v1.7.12
 * [new tag]         v1.7.13    -> v1.7.13
 * [new tag]         v1.7.2     -> v1.7.2
 * [new tag]         v1.7.3     -> v1.7.3
 * [new tag]         v1.7.4     -> v1.7.4
 * [new tag]         v1.7.5     -> v1.7.5
 * [new tag]         v1.7.6     -> v1.7.6
 * [new tag]         v1.7.7     -> v1.7.7
 * [new tag]         v1.7.8     -> v1.7.8
 * [new tag]         v1.7.9     -> v1.7.9
 * [new tag]         v1.8.0     -> v1.8.0
 * [new tag]         v1.8.0.pre -> v1.8.0.pre
 * [new tag]         v1.8.1     -> v1.8.1
 * [new tag]         v1.8.2     -> v1.8.2
 * [new tag]         v1.8.3     -> v1.8.3
 * [new tag]         v1.8.4     -> v1.8.4
 * [new tag]         v1.8.5     -> v1.8.5
 * [new tag]         v1.9.0     -> v1.9.0
 * [new tag]         v1.9.0.pre -> v1.9.0.pre
 * [new tag]         v1.9.0.pre.1 -> v1.9.0.pre.1
 * [new tag]         v1.9.0.rc  -> v1.9.0.rc
 * [new tag]         v1.9.1     -> v1.9.1
 * [new tag]         v1.9.2     -> v1.9.2
Switched to a new branch 'fetchgit'
git revision is a2343c9eabf5403d8ffcbca4dea33d18a60fc157
git human-readable version is v1.7.9-390-ga2343c9
Commit date is 2015-01-11 17:25:27 -0800
Deleted remote branch origin/0-8-stable (was 74de75e).
Deleted remote branch origin/0-9-stable (was 6b60c60).
Deleted remote branch origin/1-0-stable (was 43a74f9).
Deleted remote branch origin/1-1-stable (was bbce585).
Deleted remote branch origin/1-2-stable (was 50ce456).
Deleted remote branch origin/1-3-stable (was 2df02a3).
Deleted remote branch origin/1-5-stable (was 7235f9e).
Deleted remote branch origin/1-6-stable (was 7e67be5).
Deleted remote branch origin/1-7-stable (was 1d7ab32).
Deleted remote branch origin/1-8-stable (was 52625b1).
Deleted remote branch origin/1-9-stable (was aef89a4).
Deleted remote branch origin/1-99-dev (was da8ffe2).
Deleted remote branch origin/171 (was ef9e90f).
Deleted remote branch origin/2-0-dev (was 8dd298c).
Deleted remote branch origin/2-0-dev-archived (was b909438).
Deleted remote branch origin/2813-fix-self-dependency-bug (was b88481e).
Deleted remote branch origin/autobundle (was 7cec62a).
Deleted remote branch origin/checksum (was 7dd7e49).
Deleted remote branch origin/dont_run_git_commands_during_runtime (was eaa91b9).
Deleted remote branch origin/execless (was 8bbd5b7).
Deleted remote branch origin/fetchers_fetchers_everywhere (was 20f628c).
Deleted remote branch origin/fix-backtracking-from-child (was 7a98d5d).
Deleted remote branch origin/fix-bug-with-bundle-cache-erroring (was a4ee812).
Deleted remote branch origin/fix-thread-safety-parallel-install (was 487862b).
Deleted remote branch origin/fix-worker-cleanup-error (was b6f0a56).
Deleted remote branch origin/fix-worker-index-jruby (was d4fb9f9).
Deleted remote branch origin/fix_missing_gem_dir (was 2f62ac5).
Deleted remote branch origin/gem_tasks (was a3c2fd8).
Deleted remote branch origin/gemfile_hashing (was 3d88ab9).
Deleted remote branch origin/gh-pages (was 6d2c016).
Deleted remote branch origin/make-paralle-fetch-jruby (was 57d8890).
Deleted remote branch origin/master (was af73937).
Deleted remote branch origin/molinillo (was 178247b).
Deleted remote branch origin/new-index (was aaad341).
Deleted remote branch origin/old-gem-version (was 5df697b).
Deleted remote branch origin/parallel_threads (was b1e7b7b).
Deleted remote branch origin/platforms (was c3b003c).
Deleted remote branch origin/refactor-resolver (was 1c121ea).
Deleted remote branch origin/removing_the_spec_gil (was 5b7f695).
Deleted remote branch origin/retry_network (was 833b69c).
Deleted remote branch origin/rubygems22_exts (was 9007c94).
Deleted remote branch origin/seg-force (was 97cb33c).
Deleted remote branch origin/sources (was eefe9c6).
Deleted remote branch origin/test_default_gems (was e2cf0b1).
Deleted remote branch origin/travis-docker (was f426548).
Deleted remote branch origin/unsupported_sources (was 39e7f6e).
Deleted remote branch origin/user_agent (was 8b1d376).
Deleted remote branch origin/user_agent2 (was 2441ff1).
Deleted tag 'v1.8.0' (was 25e30aa)
Deleted tag 'v1.8.0.pre' (was 3930ccc)
Deleted tag 'v1.8.1' (was 12edaff)
Deleted tag 'v1.8.2' (was 629365b)
Deleted tag 'v1.8.3' (was 86fbeb7)
Deleted tag 'v1.8.4' (was 047c935)
Deleted tag 'v1.8.5' (was 94abab8)
Deleted tag 'v1.8.6' (was 8bc00cb)
Deleted tag 'v1.9.0' (was 34922d2)
Deleted tag 'v1.9.0.pre' (was 8765197)
Deleted tag 'v1.9.0.pre.1' (was b49e03c)
Deleted tag 'v1.9.0.rc' (was 554f40e)
Deleted tag 'v1.9.1' (was a4bc7ec)
Deleted tag 'v1.9.2' (was 6373035)
output path ‘/nix/store/q7aq9f95rnybb1snsif9271139vgsjvg-git-export’ should have r:sha256 hash ‘1l4r55n1wzr817l225l6pm97li1mxg9icd8s51cpfihh91nkdz68’, instead has ‘0q7cjmz1fsrw3yfsr3h274qjamwnw01xgaqq3h5cjbqlrni4iq7k’
cannot build derivation ‘/nix/store/jax9rqzrp6aq8q5jjxdavagp7mqgcbgn-ruby-2.1.3-p0-bundler-HEAD.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/h04qx4xj9x6c6gawqp3d62hxd1cdrjjn-bundix.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/h04qx4xj9x6c6gawqp3d62hxd1cdrjjn-bundix.drv’ failed
/run/current-system/sw/bin/nix-shell: failed to build all dependencies
~/p/nixpkgs (master)$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7171
