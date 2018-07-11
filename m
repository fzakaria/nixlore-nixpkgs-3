From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad: fix by using python-enabled boost
Date: Wed, 11 Jul 2018 03:09:18 +0000
Message-ID: <43312.c404030717@nixpkgs.nixlore.dev>
In-Reply-To: <43312@nixpkgs.nixlore.dev>
References: <43312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43312#issuecomment-404030717
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43312&attempt_id=7b67c91a-91e7-4ed4-85bf-69e422e040c9)

Attempted: freecad

Partial log (click to expand)
```
                          ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/Assign.h: In instantiation of 'struct Eigen::internal::assign_traits<Eigen::Block<Eigen::Matrix<double, -1, -1>, -1, 1, true>, Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> > > >':
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/Assign.h:506:64:   required from 'Derived& Eigen::DenseBase<Derived>::lazyAssign(const Eigen::DenseBase<OtherDerived>&) [with OtherDerived = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> > >; Derived = Eigen::Block<Eigen::Matrix<double, -1, -1>, -1, 1, true>]'
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/Assign.h:527:123:   required from 'static Derived& Eigen::internal::assign_selector<Derived, OtherDerived, false, false>::run(Derived&, const OtherDerived&) [with Derived = Eigen::Block<Eigen::Matrix<double, -1, -1>, -1, 1, true>; OtherDerived = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> > >]'
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/Assign.h:571:62:   required from 'Derived& Eigen::MatrixBase<Derived>::operator=(const Eigen::DenseBase<OtherDerived>&) [with OtherDerived = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> > >; Derived = Eigen::Block<Eigen::Matrix<double, -1, -1>, -1, 1, true>]'
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/GeneralProduct.h:266:138:   required from 'void Eigen::GeneralProduct<Lhs, Rhs, 2>::set::operator()(const Dst&, const Src&) const [with Dst = Eigen::Block<Eigen::Matrix<double, -1, -1>, -1, 1, true>; Src = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> > >; Lhs = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> >; Rhs = Eigen::Transpose<Eigen::Matrix<double, -1, 1> >]'
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/GeneralProduct.h:232:9:   required from 'void Eigen::internal::outer_product_selector_run(const ProductType&, Dest&, const Func&, const Eigen::internal::false_type&) [with ProductType = Eigen::GeneralProduct<Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> >, Eigen::Transpose<Eigen::Matrix<double, -1, 1> >, 2>; Dest = Eigen::Matrix<double, -1, -1>; Func = Eigen::GeneralProduct<Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> >, Eigen::Transpose<Eigen::Matrix<double, -1, 1> >, 2>::set]'
/nix/store/nlpznszsbhfys3vlmd2gzxmyh58qsmrn-eigen-3.2.10/include/eigen3/Eigen/src/Core/GeneralProduct.h:279:43:   required from 'void Eigen::GeneralProduct<Lhs, Rhs, 2>::evalTo(Dest&) const [with Dest = Eigen::Matrix<double, -1, -1>; Lhs = Eigen::CwiseUnaryOp<Eigen::internal::scalar_multiple_op<double>, const Eigen::Matrix<double, -1, 1> >; Rhs = Eigen::Transpose<Eigen::Matrix<double, -1, 1> >]'
building of '/nix/store/kgpyaxw7rb65lybkdpf9zx69q1m7cpca-freecad-0.17.drv' timed out after 3600 seconds
error: build of '/nix/store/kgpyaxw7rb65lybkdpf9zx69q1m7cpca-freecad-0.17.drv' failed
```
