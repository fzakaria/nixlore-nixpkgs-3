From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Nginx formatter
Date: Sat, 29 Dec 2018 21:18:56 +0000
Message-ID: <34985.c450520777@nixpkgs.nixlore.dev>
In-Reply-To: <34985@nixpkgs.nixlore.dev>
References: <34985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34985#issuecomment-450520777
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm really not in favor of this. Both pulling in python and having a new option sound like bad solutions to the problem. When we are the ones who generate such a crippled Nix file, we should also be responsible for fixing it!

The solution I'm proposing is to generate the file in a way similar to what I've done in https://github.com/NixOS/nixpkgs/pull/45470. That is, having a `config` option with a type of a nix value representing the configuration file in a reasonable way, then converting this to a list of lines and concatenate them all.

As a side effect this has the advantage that users are able to override default settings easily. A slight problem with this is that verbatim options can't be formatted this way, but if such a `config` option exists, users may not even need many verbatim options anymore anyways. Also it's a great integration into the module system with almost no cost.

As an example, this is how the start of the config as specified in nginx/default.nix could look like:

```nix
{
  config = {
    user = "${cfg.user} ${cfg.group}";
    error_log = cfg.logError;
    daemon = false;
    
    # No need for null check, null values automatically have no effect
    events = cfg.eventsConfig;
    
    http = mkIf cfg.recommendedOptimisation {
      sendfile = true;
      tcp_nopush = true;
      tcp_nodelay = true;
      keepalive_timeout = 65;
      types_hash_max_size = 2048;
    } // {
      # A list generates a key-value entry for every element
      include = [
        "${cfg.package}/conf/mime.types"
        "${cfg.package}/conf/fastcgi.conf"
        "${cfg.package}/conf/uwsgi_params"
      ];
      resolver = mkIf (cfg.resolver.addresses != [])
        "${toString cfg.resolver.addresses} ${optionalString (cfg.resolver.valid != "") "valid=${cfg.resolver.valid}"}";
      
      ssl_protocols = cfg.sslProtocols;
    };
  };
}
```
