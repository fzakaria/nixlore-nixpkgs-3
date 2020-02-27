From: "bavramor" <bavramor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Composer needs more ram
Date: Thu, 27 Feb 2020 14:14:10 +0000
Message-ID: <73816.c591992597@nixpkgs.nixlore.dev>
In-Reply-To: <73816@nixpkgs.nixlore.dev>
References: <73816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73816#issuecomment-591992597
X-GitHub-Login: bavramor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem here with Drupal. I tried 2 G and 4 G memorylimit, but still the problem. What can I do about it?

composer create-project drupal-composer/drupal-project:8.x-dev aygika
Installing drupal-composer/drupal-project (8.x-dev 04a3fe08d35bfdbdcb9718556fbe8181cd111ff0)
  - Installing drupal-composer/drupal-project (8.x-dev 04a3fe0): Cloning 04a3fe08d3 from cache
Created project in aygika
> DrupalProject\composer\ScriptHandler::checkComposerVersion
Loading composer repositories with package information
Updating dependencies (including require-dev)

Fatal error: Allowed memory size of 1610612736 bytes exhausted (tried to allocate 67108864 bytes) in phar:///nix/store/62y7dpr89kl0lv2znybm0kinip968n7n-php-composer-1.9.0/libexec/composer/composer.phar/src/Composer/DependencyResolver/Solver.php on line 223

Check https://getcomposer.org/doc/articles/troubleshooting.md#memory-limit-errors for more info on how to handle out of memory errors.
