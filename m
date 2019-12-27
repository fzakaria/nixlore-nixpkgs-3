From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mikutter: 3.8.7 -> 4.0.0
Date: Fri, 27 Dec 2019 00:45:22 +0000
Message-ID: <76510.r336640056@nixpkgs.nixlore.dev>
In-Reply-To: <76510@nixpkgs.nixlore.dev>
References: <76510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76510#pullrequestreview-336640056
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for the update. Looks like the GTK 3 version did not make the cut :frowning_woman: https://dev.mikutter.hachune.net/issues/887

Does not start for me but at least it builds now :heavy_check_mark:
```ShellSession
$ result/bin/mikutter 
/nix/store/bw65vxq2sfz14giqjp7y3ysp8y7ybycg-mikutter-4.0.0-gems/lib/ruby/gems/2.6.0/gems/memoist-0.16.2/lib/memoist.rb:102: warning: already initialized constant Memoist::MemoizedMethod
/nix/store/55i81r45cmsklk26phl6iydy1d1plc55-ruby2.6.5-memoist-0.16.2/lib/ruby/gems/2.6.0/gems/memoist-0.16.2/lib/memoist.rb:102: warning: previous definition of MemoizedMethod was here
'ErbParser' is ignored.
'RubyParser' is ignored.
Traceback (most recent call last):
	24: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/mikutter.rb:56:in `<main>'
	23: from /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:72:in `require'
	22: from /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:72:in `require'
	21: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/boot/load_plugin.rb:10:in `<top (required)>'
	20: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:98:in `load_all'
	19: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:38:in `each_spec'
	18: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:35:in `each'
	17: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:35:in `each'
	16: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:40:in `block in each_spec'
	15: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:99:in `block in load_all'
	14: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:149:in `load'
	13: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/utils.rb:288:in `atomic'
	12: from /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0/monitor.rb:235:in `mon_synchronize'
	11: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/utils.rb:288:in `block in atomic'
	10: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:159:in `block in load'
	 9: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/core/miquire_plugin.rb:159:in `load'
	 8: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/plugin/image_file_cache/image_file_cache.rb:5:in `<top (required)>'
	 7: from /nix/store/bw65vxq2sfz14giqjp7y3ysp8y7ybycg-mikutter-4.0.0-gems/lib/ruby/gems/2.6.0/gems/pluggaloid-1.2.0/lib/pluggaloid/plugin.rb:36:in `create'
	 6: from /nix/store/bw65vxq2sfz14giqjp7y3ysp8y7ybycg-mikutter-4.0.0-gems/lib/ruby/gems/2.6.0/gems/pluggaloid-1.2.0/lib/pluggaloid/plugin.rb:36:in `instance_eval'
	 5: from /nix/store/0ws7mp4vzraa639p9mqmfwhm50pxbc1l-mikutter-4.0.0/plugin/image_file_cache/image_file_cache.rb:11:in `block in <top (required)>'
	 4: from /nix/store/smznjdwfysigcaly8n01wxxsidx3qp08-ruby2.6.5-moneta-1.2.1/lib/ruby/gems/2.6.0/gems/moneta-1.2.1/lib/moneta.rb:165:in `build'
	 3: from /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:72:in `require'
	 2: from /nix/store/7l24siwk9yw0znjpcapq0rvpdghxmwsc-ruby-2.6.5/lib/ruby/2.6.0/rubygems/core_ext/kernel_require.rb:72:in `require'
	 1: from /nix/store/bw65vxq2sfz14giqjp7y3ysp8y7ybycg-mikutter-4.0.0-gems/lib/ruby/gems/2.6.0/gems/moneta-1.2.1/lib/moneta/builder.rb:1:in `<top (required)>'
/nix/store/bw65vxq2sfz14giqjp7y3ysp8y7ybycg-mikutter-4.0.0-gems/lib/ruby/gems/2.6.0/gems/moneta-1.2.1/lib/moneta/builder.rb:4:in `<module:Moneta>': uninitialized constant Moneta::Builder (NameError)
```

Reviewed-by: jtojnar <jtojnar@users.noreply.github.com>
