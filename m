From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vagrant broken in a new WiFi network
Date: Mon, 30 Jul 2018 09:14:40 +0000
Message-ID: <44223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44223
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've temporarily moved to another place, and now that I am on the new WiFi, I experience the following.

When I call most of vagrant commands, I get the following error:

```
[ihar@laptop:~/boxes/ct]$ vagrant up
/nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:111:in `=~': stack level too deep (SystemStackError)
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:111:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:94:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:45:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:12:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:34:in `bind'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:655:in `bind_random_port'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:765:in `block (2 levels) in lazy_initialize'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:748:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:748:in `block in lazy_initialize'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:743:in `synchronize'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:743:in `lazy_initialize'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:778:in `sender'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:525:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	 ... 2426 levels...
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:103:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:52:in `getaddresses'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:52:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:811:in `send'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:673:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:529:in `block in fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1133:in `block (3 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1131:in `block (2 levels) in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1130:in `block in resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:1128:in `resolv'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:520:in `fetch_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:510:in `each_resource'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:407:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:117:in `block in each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:116:in `each_address'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:94:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv.rb:45:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:12:in `getaddress'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/resolv-replace.rb:25:in `initialize'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:904:in `open'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:904:in `block in connect'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/timeout.rb:93:in `block in timeout'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/timeout.rb:103:in `timeout'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:902:in `connect'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:887:in `do_start'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:876:in `start'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:1407:in `request'
	from /nix/store/4fi9gbwcmd78zjymj4zdvfn68yzh2938-ruby-2.4.4/lib/ruby/2.4.0/net/http.rb:1165:in `get'
	from /nix/store/7wq1sxnc90mzn8bry8n58i1fqdx2hflf-ruby2.4.4-hashicorp-checkpoint-0.1.5/lib/ruby/gems/2.4.0/gems/hashicorp-checkpoint-0.1.5/lib/checkpoint.rb:91:in `check'
	from /nix/store/1i29w05n3kyk46gx4m1hlv96324brmdv-vagrant-2.0.2/lib/ruby/gems/2.4.0/gems/vagrant-2.0.2/lib/vagrant/util/checkpoint_client.rb:78:in `block in check'
```

### Steps to reproduce

Just install vagrant and then call vagrant global-status.

## Technical details

```
[ihar@laptop:~/boxes/ct]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.56, NixOS, 18.03.132915.d6c6c7fcec6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ihar): `""`
 - channels(root): `"nixos-18.03.132915.d6c6c7fcec6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

```
[ihar@laptop:~/boxes/ct]$ vagrant --version
Vagrant 2.0.2
```

The workaround works as follows:
```
export VAGRANT_DISABLE_RESOLV_REPLACE=1
```

I believe this issue is the same as: https://github.com/hashicorp/vagrant/issues/9595 that was fixed in 2.0.4: https://github.com/hashicorp/vagrant/pull/9644/commits/30e7e81eab1d7fbb65ceb79afe3133e8df59b1e4 (it's still 2.0.2 in my nixos setup).

My `/etc/resolv.conf` is as follows:

```
[ihar@laptop:~]$ cat /etc/resolv.conf 
# Generated by resolvconf
nameserver fe80::1%wlp4s0
nameserver 192.168.100.1
options edns0
```

I guess the proper fix is to either export this envvar for all users, or to bump vagrant version.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44223
