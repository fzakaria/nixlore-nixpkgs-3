From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docuseal: update gems (rails 8.1.3.1 -> 8.1.4.1)
Date: Tue, 15 Dec 2026 20:39:28 +0000
Message-ID: <602644.c7749100541@nixpkgs.nixlore.dev>
In-Reply-To: <602644@nixpkgs.nixlore.dev>
References: <602644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602644#issuecomment-7749100541
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215203928.XVwaeSI5-vGZNRUO9EuKLlU2zBoFoI_P_VHSBLj6LPs@z>

when running the tests I am getting:
```
vm-test-run-docuseal> machine # [   37.160555] systemd[1]: Starting DocuSeal server...
vm-test-run-docuseal> machine # [   37.196095] systemd[1]: Started DocuSeal server.
vm-test-run-docuseal> machine # [   37.875772] rails[1128]: `/` is not writable.
vm-test-run-docuseal> machine # [   37.877294] rails[1128]: Bundler will use `/tmp/bundler20261215-1128-sz1idq1128' as your home directory temporarily.
vm-test-run-docuseal> machine # [   38.456238] rails[1128]: => Booting Puma
vm-test-run-docuseal> machine # [   38.456942] rails[1128]: => Rails 8.1.4.1 application starting in production
vm-test-run-docuseal> machine # [   38.458085] rails[1128]: => Run `bin/rails server --help` for more startup options
vm-test-run-docuseal> machine # [   38.945268] rails[1172]: `/` is not writable.
vm-test-run-docuseal> machine # [   38.947303] rails[1172]: Bundler will use `/tmp/bundler20261215-1172-22cq1r1172' as your home directory temporarily.
vm-test-run-docuseal> machine # [   39.199064] rails[1128]: Exiting
vm-test-run-docuseal> machine # [   39.200730] rails[1128]: /nix/store/r97pjzrbrr65gkjl3x1wjs7758xd7p6k-ruby4.0-ffi-1.17.4/lib/ruby/gems/4.0.0/gems/ffi-1.17.4/lib/ffi/library.rb:216:in 'FFI)
vm-test-run-docuseal> machine # [   39.204796] rails[1128]: 	from /nix/store/xifgpbvhmb6986cxpgflxd7g559i3vr0-docuseal-3.4.3/lib/pdfium.rb:113:in '<class:Pdfium>'
vm-test-run-docuseal> machine # [   39.210228] rails[1128]: 	from /nix/store/xifgpbvhmb6986cxpgflxd7g559i3vr0-docuseal-3.4.3/lib/pdfium.rb:3:in '<main>'
vm-test-run-docuseal> machine # [   39.214177] rails[1128]: 	from /nix/store/3yas555lhcl98xn0h773cib47h5xdvw8-ruby-4.0.10/lib/ruby/4.0.0/bundled_gems.rb:60:in 'Kernel.require'
vm-test-run-docuseal> machine # [   39.218214] rails[1128]: 	from /nix/store/3yas555lhcl98xn0h773cib47h5xdvw8-ruby-4.0.10/lib/ruby/4.0.0/bundled_gems.rb:60:in 'block (2 levels) in Kernel'
vm-test-run-docuseal> machine # [   39.223250] rails[1128]: 	from /nix/store/vz1j7cvbljgn2g441savqansvhilnb9q-ruby4.0-bootsnap-1.23.0/lib/ruby/gems/4.0.0/gems/bootsnap-1.23.0/lib/bootsna'
vm-test-run-docuseal> machine # [   39.225893] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.228325] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.234462] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.237519] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.240503] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.245157] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.251079] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.254894] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.257538] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.260715] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.263163] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.266675] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.269181] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.272758] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.275324] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.277556] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.280958] rails[1128]: 	from /nix/store/szpmyrbxhssd0nnz0k5k5cwv5y0c3s8b-ruby4.0-zeitwerk-2.8.3/lib/ruby/gems/4.0.0/gems/zeitwerk-2.8.3/lib/zeitwerk/'
vm-test-run-docuseal> machine # [   39.283885] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.286377] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.289240] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.291721] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.294731] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:231:in'
vm-test-run-docuseal> machine # [   39.297265] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:353:in'
vm-test-run-docuseal> machine # [   39.300100] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:434:in'
vm-test-run-docuseal> machine # [   39.302660] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:352:in'
vm-test-run-docuseal> machine # [   39.305974] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.308605] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.311255] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:350:in'
vm-test-run-docuseal> machine # [   39.313561] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:350:in'
vm-test-run-docuseal> machine # [   39.316756] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:229:in'
vm-test-run-docuseal> machine # [   39.318927] rails[1128]: 	from /nix/store/az26ln4qvxiw06428bn0lq382d49f861-ruby4.0-tsort-0.2.0/lib/ruby/gems/4.0.0/gems/tsort-0.2.0/lib/tsort.rb:208:in'
vm-test-run-docuseal> machine # [   39.321475] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.324202] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.327730] rails[1128]: 	from /nix/store/xifgpbvhmb6986cxpgflxd7g559i3vr0-docuseal-3.4.3/config/environment.rb:7:in '<main>'
vm-test-run-docuseal> machine # [   39.329697] rails[1128]: 	from config.ru:3:in 'Kernel#require_relative'
vm-test-run-docuseal> machine # [   39.330794] rails[1128]: 	from config.ru:3:in 'block (2 levels) in <main>'
vm-test-run-docuseal> machine # [   39.331916] rails[1128]: 	from /nix/store/z2bljj2lf5wq4w4wwk8p7naqqz8f17g5-ruby4.0-rack-3.2.9/lib/ruby/gems/4.0.0/gems/rack-3.2.9/lib/rack/builder.rb:1'
vm-test-run-docuseal> machine # [   39.334142] rails[1128]: 	from /nix/store/z2bljj2lf5wq4w4wwk8p7naqqz8f17g5-ruby4.0-rack-3.2.9/lib/ruby/gems/4.0.0/gems/rack-3.2.9/lib/rack/builder.rb:1'
vm-test-run-docuseal> machine # [   39.336601] rails[1128]: 	from /nix/store/z2bljj2lf5wq4w4wwk8p7naqqz8f17g5-ruby4.0-rack-3.2.9/lib/ruby/gems/4.0.0/gems/rack-3.2.9/lib/rack/builder.rb:9'
vm-test-run-docuseal> machine # [   39.338869] rails[1128]: 	from /nix/store/z2bljj2lf5wq4w4wwk8p7naqqz8f17g5-ruby4.0-rack-3.2.9/lib/ruby/gems/4.0.0/gems/rack-3.2.9/lib/rack/builder.rb:6'
vm-test-run-docuseal> machine # [   39.341187] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.343814] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.348140] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.350524] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.352903] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.355369] rails[1128]: 	from /nix/store/jmggdrd2lfi4603djsqyhfbd851dkh11-ruby4.0-rackup-2.3.1/lib/ruby/gems/4.0.0/gems/rackup-2.3.1/lib/rackup/server'
vm-test-run-docuseal> machine # [   39.357661] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.361220] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.364157] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.366702] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.369540] rails[1128]: 	from /nix/store/dz5k7gc8jjylmg7caiq343b2jfy9r7wi-ruby4.0-thor-1.5.0/lib/ruby/gems/4.0.0/gems/thor-1.5.0/lib/thor/command.rb:2'
vm-test-run-docuseal> machine # [   39.373104] rails[1128]: 	from /nix/store/dz5k7gc8jjylmg7caiq343b2jfy9r7wi-ruby4.0-thor-1.5.0/lib/ruby/gems/4.0.0/gems/thor-1.5.0/lib/thor/invocation.r'
vm-test-run-docuseal> machine # [   39.375551] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.378188] rails[1128]: 	from /nix/store/dz5k7gc8jjylmg7caiq343b2jfy9r7wi-ruby4.0-thor-1.5.0/lib/ruby/gems/4.0.0/gems/thor-1.5.0/lib/thor.rb:538:in 'T'
vm-test-run-docuseal> machine # [   39.380349] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.382845] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.385336] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.387767] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.390807] rails[1128]: 	from /nix/store/9wbh603vrla7s4zwy69xdwgyzc4mwd5l-ruby4.0-railties-8.1.4.1/lib/ruby/gems/4.0.0/gems/railties-8.1.4.1/lib/rails'
vm-test-run-docuseal> machine # [   39.394263] rails[1128]: 	from /nix/store/3yas555lhcl98xn0h773cib47h5xdvw8-ruby-4.0.10/lib/ruby/4.0.0/bundled_gems.rb:60:in 'Kernel.require'
vm-test-run-docuseal> machine # [   39.396185] rails[1128]: 	from /nix/store/3yas555lhcl98xn0h773cib47h5xdvw8-ruby-4.0.10/lib/ruby/4.0.0/bundled_gems.rb:60:in 'block (2 levels) in Kernel'
vm-test-run-docuseal> machine # [   39.398336] rails[1128]: 	from /nix/store/vz1j7cvbljgn2g441savqansvhilnb9q-ruby4.0-bootsnap-1.23.0/lib/ruby/gems/4.0.0/gems/bootsnap-1.23.0/lib/bootsna'
vm-test-run-docuseal> machine # [   39.401281] rails[1128]: 	from /nix/store/xifgpbvhmb6986cxpgflxd7g559i3vr0-docuseal-3.4.3/bin/.rails-wrapped:4:in '<main>'
```
